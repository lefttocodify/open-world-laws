import OWL.World.CU.Cells.GovJudiciaryJudgeSelection.Encoding

/-!
# Cuba's judge selection: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovJudiciaryJudgeSelection

open OWL OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-- The first day of the Ley No. 82/1997. -/
def firstOf82 : Date := { year := 1998, month := 1, day := 1 }

/-- The day before the Reglamento of the Ley No. 82/1997 was published. -/
def lastWithoutRegulation : Date := { year := 1998, month := 2, day := 1 }

/-- The first day of the Reglamento of the Ley No. 82/1997. -/
def firstOfRegulation : Date := { year := 1998, month := 2, day := 2 }

/-- The day before the Decreto-Ley No. 215 of 2000, on the military courts. -/
def lastBefore215 : Date := { year := 2000, month := 12, day := 26 }

/-- The first day of the Decreto-Ley No. 215 of 2000. -/
def firstOf215 : Date := { year := 2000, month := 12, day := 27 }

/-- The day before the Ley No. 97/2002, on the military courts. -/
def lastOf215 : Date := { year := 2003, month := 5, day := 8 }

/-- The first day of the Ley No. 97/2002. -/
def firstOf97 : Date := { year := 2003, month := 5, day := 9 }

/-- The day before the Constitution of 2019. -/
def lastOf82Alone : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def firstOfConstitution : Date := { year := 2019, month := 4, day := 10 }

/-- The first day of the Ley No. 127/2019, on the election of governors. -/
def firstOf127 : Date := { year := 2019, month := 7, day := 13 }

/-- The day before the Leyes No. 131 and No. 132 of 2019 came into force. -/
def lastBefore131 : Date := { year := 2020, month := 1, day := 15 }

/-- The first day of the Leyes No. 131 and No. 132 of 2019. -/
def firstOf131 : Date := { year := 2020, month := 1, day := 16 }

/-- The last day of the provincial assemblies. -/
def lastOfAssemblies : Date := { year := 2020, month := 2, day := 7 }

/-- The day set for the governors and the provincial councils to take office. -/
def firstOfGovernors : Date := { year := 2020, month := 2, day := 8 }

/-- The day before the mirror holds the Acuerdo No. 24/2020. -/
def lastBeforeAgreement : Date := { year := 2020, month := 3, day := 24 }

/-- The day from which the mirror holds the Acuerdo No. 24/2020, its publication. -/
def firstOfAgreement : Date := { year := 2020, month := 3, day := 25 }

/-- The last day of the Ley No. 82/1997. -/
def lastOf82 : Date := { year := 2021, month := 12, day := 31 }

/-- The first day of the Ley No. 140/2021. -/
def firstOf140 : Date := { year := 2022, month := 1, day := 1 }

/-- The day before the Reglamento of the Ley No. 140/2021. -/
def lastBeforeRules : Date := { year := 2022, month := 1, day := 18 }

/-- The first day of the Reglamento of the Ley No. 140/2021. -/
def firstOfRules : Date := { year := 2022, month := 1, day := 19 }

/-- The day before the Ley No. 146/2021, on the military courts. -/
def lastBeforeMilitaryLaw : Date := { year := 2022, month := 1, day := 31 }

/-- The first day of the Ley No. 146/2021. -/
def firstOfMilitaryLaw : Date := { year := 2022, month := 2, day := 1 }

/-- The day before the regulation of the Ley No. 146. -/
def lastBeforeMilitaryRules : Date := { year := 2022, month := 6, day := 12 }

/-- The first day of the regulation of the Ley No. 146. -/
def firstOfMilitaryRules : Date := { year := 2022, month := 6, day := 13 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- More than half of all the members. -/
def overHalfOfAll : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- More than half of the votes cast. -/
def overHalfOfCast : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }

/-- More than half of the valid votes. -/
def overHalfOfValid : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }

/-- More than half of the members present. -/
def overHalfOfPresent : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }

/-- Every member. -/
def allOfThem : VoteThreshold :=
  { share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }

/-- A municipal judge, chosen without the competition. -/
def municipalDirect : Local :=
  { post := .municipal, direct := true, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- A judge of a provincial court. -/
def provincial : Local :=
  { post := .provincial, direct := false, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- A judge of a provincial court, chosen without the competition. -/
def provincialDirect : Local :=
  { post := .provincial, direct := true, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- A judge of Isla de la Juventud, chosen without the competition. -/
def islandDirect : Local :=
  { post := .island, direct := true, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- The head of a provincial court. -/
def provincialHead : Local :=
  { post := .provincialHead, direct := false, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- The head of a provincial court, chosen without the competition. -/
def provincialHeadDirect : Local :=
  { post := .provincialHead, direct := true, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- A judge of Isla de la Juventud. -/
def island : Local :=
  { post := .island, direct := false, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- The head of the special court of Isla de la Juventud. -/
def islandHead : Local :=
  { post := .islandHead, direct := false, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- The head of that court, chosen without the competition. -/
def islandHeadDirect : Local :=
  { post := .islandHead, direct := true, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- The head of that court, during an exceptional situation. -/
def islandHeadExceptional : Local :=
  { post := .islandHead, direct := false, recess := false,
    exceptional := true, began := .current, directs := false,
    graduate := false }

/-- A judge of the Supreme Court. -/
def supreme : Local :=
  { post := .supreme, direct := false, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- A judge of the Supreme Court, chosen without the competition. -/
def supremeDirect : Local :=
  { post := .supreme, direct := true, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- A judge of the Supreme Court, chosen between sessions. -/
def supremeRecess : Local :=
  { post := .supreme, direct := false, recess := true,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- A judge of the Supreme Court, chosen without the competition and chosen between sessions. -/
def supremeDirectRecess : Local :=
  { post := .supreme, direct := true, recess := true,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- A vice-president of the Supreme Court. -/
def supremeVice : Local :=
  { post := .supremeVice, direct := false, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- A vice-president of the Supreme Court, chosen between sessions. -/
def supremeViceRecess : Local :=
  { post := .supremeVice, direct := false, recess := true,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- The President of the Supreme Court. -/
def supremePresident : Local :=
  { post := .supremePresident, direct := false, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- The President of the Supreme Court, chosen between sessions. -/
def supremePresidentRecess : Local :=
  { post := .supremePresident, direct := false, recess := true,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- A municipal judge, in an exceptional situation. -/
def municipalExceptional : Local :=
  { post := .municipal, direct := false, recess := false,
    exceptional := true, began := .current, directs := false,
    graduate := false }

/-- A municipal judge whose revocation began before 2022. -/
def municipalEarlier : Local :=
  { post := .municipal, direct := false, recess := false,
    exceptional := false, began := .byAssembly, directs := false,
    graduate := false }

/-- A municipal judge chosen without the competition, whose revocation began before 2022. -/
def municipalDirectEarlier : Local :=
  { post := .municipal, direct := true, recess := false,
    exceptional := false, began := .byAssembly, directs := false,
    graduate := false }

/-- A judge of a provincial court whose revocation began before 2022. -/
def provincialEarlier : Local :=
  { post := .provincial, direct := false, recess := false,
    exceptional := false, began := .byAssembly, directs := false,
    graduate := false }

/-- The head of a provincial court whose revocation began before 2022. -/
def provincialHeadEarlier : Local :=
  { post := .provincialHead, direct := false, recess := false,
    exceptional := false, began := .byAssembly, directs := false,
    graduate := false }

/-- A judge of Isla de la Juventud whose revocation began before 2022. -/
def islandEarlier : Local :=
  { post := .island, direct := false, recess := false,
    exceptional := false, began := .byAssembly, directs := false,
    graduate := false }

/-- The head of the special court of Isla de la Juventud whose revocation began before 2022. -/
def islandHeadEarlier : Local :=
  { post := .islandHead, direct := false, recess := false,
    exceptional := false, began := .byAssembly, directs := false,
    graduate := false }

/-- A judge of the Supreme Court whose revocation began before 2022. -/
def supremeEarlier : Local :=
  { post := .supreme, direct := false, recess := false,
    exceptional := false, began := .byAssembly, directs := false,
    graduate := false }

/-- A vice-president of the Supreme Court whose revocation began before 2022. -/
def supremeViceEarlier : Local :=
  { post := .supremeVice, direct := false, recess := false,
    exceptional := false, began := .byAssembly, directs := false,
    graduate := false }

/-- The President of the Supreme Court, whose revocation began before 2022. -/
def supremePresidentEarlier : Local :=
  { post := .supremePresident, direct := false, recess := false,
    exceptional := false, began := .byAssembly, directs := false,
    graduate := false }

/-- A municipal judge whose revocation began before 2022, in an exceptional situation. -/
def municipalExceptionalEarlier : Local :=
  { post := .municipal, direct := false, recess := false,
    exceptional := true, began := .byAssembly, directs := false,
    graduate := false }

/-- The examining board holds the competition. -/
def examined : Step := .examination (.other "tribunal examinador")

/-- The Governing Council of the Supreme Court approves, by more than half of the votes cast and
with all its members present. -/
def approved : Step := .vote .judicialCouncil [overHalfOfCast] [allOfThem]

/-- The president of a municipal court. -/
def municipalPresident : Local :=
  { post := .municipal, direct := false, recess := false,
    exceptional := false, began := .current, directs := true,
    graduate := false }

/-- The president of a municipal court, chosen without the competition. -/
def municipalPresidentDirect : Local :=
  { post := .municipal, direct := true, recess := false,
    exceptional := false, began := .current, directs := true,
    graduate := false }

/-- The president of a chamber of the Supreme Court. -/
def chamberPresident : Local :=
  { post := .supreme, direct := false, recess := false,
    exceptional := false, began := .current, directs := true,
    graduate := false }

/-- A municipal judge whom a Provincial Council elected and whose revocation began before
2022. -/
def municipalOfCouncil : Local :=
  { post := .municipal, direct := false, recess := false,
    exceptional := false, began := .byCouncil, directs := false,
    graduate := false }

/-- The same, chosen without the competition. -/
def municipalDirectOfCouncil : Local :=
  { post := .municipal, direct := true, recess := false,
    exceptional := false, began := .byCouncil, directs := false,
    graduate := false }

/-- The head of a provincial court, with the same history. -/
def provincialHeadOfCouncil : Local :=
  { post := .provincialHead, direct := false, recess := false,
    exceptional := false, began := .byCouncil, directs := false,
    graduate := false }

/-- A judge of the island without the competition, whose revocation began before 2022. -/
def islandDirectEarlier : Local :=
  { post := .island, direct := true, recess := false,
    exceptional := false, began := .byAssembly, directs := false,
    graduate := false }

/-- A graduate linked to the courts, whose final exercise counts as the competition. -/
def graduate : Local :=
  { post := .municipal, direct := false, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := true }

/-- The same, who also presides the court. -/
def graduatePresident : Local :=
  { post := .municipal, direct := false, recess := false,
    exceptional := false, began := .current, directs := true,
    graduate := true }

/-- The same graduate, with a revocation begun before 2022 against a judge whom an assembly elected.
-/
def graduateEarlier : Local :=
  { post := .municipal, direct := false, recess := false,
    exceptional := false, began := .byAssembly, directs := false,
    graduate := true }

/-- The same, whom a Provincial Council had elected. -/
def graduateOfCouncil : Local :=
  { post := .municipal, direct := false, recess := false,
    exceptional := false, began := .byCouncil, directs := false,
    graduate := true }

/-- The vice-president who heads the Dirección de Tribunales Militares. -/
def militaryVice : Local :=
  { post := .militaryVice, direct := false, recess := false,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- The same, elected between two sessions of the Assembly. -/
def militaryViceRecess : Local :=
  { post := .militaryVice, direct := false, recess := true,
    exceptional := false, began := .current, directs := false,
    graduate := false }

/-- The same office, with a revocation begun before 2022. -/
def militaryViceEarlier : Local :=
  { post := .militaryVice, direct := false, recess := false,
    exceptional := false, began := .byAssembly, directs := false,
    graduate := false }

/-- The same office, with a revocation begun in January 2022. -/
def militaryViceJanuary : Local :=
  { post := .militaryVice, direct := false, recess := false,
    exceptional := false, began := .inJanuary, directs := false,
    graduate := false }

/-- The same office, in an exceptional situation. -/
def militaryViceExceptional : Local :=
  { post := .militaryVice, direct := false, recess := false,
    exceptional := true, began := .current, directs := false,
    graduate := false }

/-- Today a judge enters by the competition and is elected by the Governing Council of the Supreme
Court, on the proposal of the provincial court's council, for no term. -/
theorem a_judge_today :
    (cell.standard day2026).1 = "professional-judge" ∧
    (cell.standard day2026).2.value?.map (·.nominate.value?) = some (some (.application)) ∧
    (cell.standard day2026).2.value?.map (·.appoint.value?) = some (some [examined, .consultation
      (.other
      "Comisión de Cuadros del Tribunal Provincial Popular"), .initiative [.actor (.other
      "Consejo de Gobierno del Tribunal Provincial Popular")], .elect .judicialCouncil]) ∧
    (cell.standard day2026).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.standard day2026).2.value?.map (·.term.value?) = some (some {}) := by
  and_intros <;> rfl

/-- Today the council that elected a judge revokes them for a cause of the law: on its own
initiative, on a proposal that the council of the provincial court approved, at the instance of the
court's President in a serious case, or for a notable loss of capacity after hearing the union. -/
theorem how_a_judge_is_removed_today :
    (cell.standard day2026).2.value?.map (·.remove.value?) = some (some [.forCause [.consultation
      (.other "Presidente del Tribunal Supremo Popular"), .consultation (.other
      "Presidente del Tribunal Provincial Popular"), .vote .judicialCouncil [overHalfOfCast]
      [allOfThem]], .forCause [.vote (.other
      "Consejo de Gobierno del Tribunal Provincial Popular") [overHalfOfCast] [allOfThem],
      .initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote
      .judicialCouncil [overHalfOfCast] [allOfThem]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote .judicialCouncil [overHalfOfCast]
      [allOfThem]], .forCause [.consultation (.other "Presidente del Tribunal Supremo Popular"),
      .consultation (.other "Presidente del Tribunal Provincial Popular"), .consultation (.other
      "organización sindical"), .vote .judicialCouncil [overHalfOfCast] [allOfThem]]]) ∧
    isPartial (cell.standard day2026).2 = false := by
  and_intros <;> rfl

/-- On the cell's first day the Provincial Assembly elects a municipal judge, after hearing the
president of the Municipal Assembly, for no term. -/
theorem a_judge_in_1998 :
    (cell.standard firstOf82).1 = "municipal-judge" ∧
    (cell.standard firstOf82).2.value?.map (·.nominate.value?) = some (some (.application)) ∧
    (cell.standard firstOf82).2.value?.map (·.appoint) = some (.undetermined
      [regulationOf1990]) ∧
    (cell.standard firstOf82).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.standard firstOf82).2.value?.map (·.term) = some (.determined {} [a52]) ∧
    (cell.standard firstOf82).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote (.other
      "Asamblea Provincial del Poder Popular") [overHalfOfCast] [overHalfOfAll]], .forCause
      [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote (.other
      "Asamblea Provincial del Poder Popular") [overHalfOfCast] [overHalfOfAll]]]) := by
  and_intros <;> rfl

/-- From 2 February 1998 the Reglamento of the Ley No. 82 says who holds the competition and how the
Governing Council votes on a candidacy. The day before, the first is left to a person. -/
theorem how_the_council_approves_since_the_regulation_of_1998 :
    (cell.standard lastWithoutRegulation).2.value?.map (·.appoint) = some (.undetermined
      [regulationOf1990]) ∧
    (cell.standard firstOfRegulation).1 = "municipal-judge" ∧
    (cell.standard firstOfRegulation).2.value?.map (·.appoint.value?) = some (some [examined,
      approved, .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .consultation (.other
      "Presidente de la Asamblea Municipal del Poder Popular"), .elect (.other
      "Asamblea Provincial del Poder Popular")]) ∧
    (cell.standard firstOfRegulation).2.value?.map (·.remove.value?) =
      (cell.standard firstOf82).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfRegulation municipalDirect).1 = "without-competition" ∧
    (cell.fire firstOfRegulation municipalDirect).2.value?.map (·.appoint.value?) = some (some
      [approved, .consultation (.other "Presidente de la Asamblea Municipal del Poder Popular"),
      .elect (.other "Asamblea Provincial del Poder Popular")]) ∧
    (cell.fire firstOfRegulation provincial).1 = "provincial-judge" ∧
    (cell.fire firstOfRegulation provincial).2.value?.map (·.appoint.value?) = some (some
      [examined, approved, .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect (.other
      "Asamblea Provincial del Poder Popular")]) ∧
    (cell.fire firstOfRegulation provincialHead).1 = "provincial-head" ∧
    (cell.fire firstOfRegulation provincialHead).2.value?.map (·.appoint.value?) = some (some
      [approved, .elect (.other "Asamblea Provincial del Poder Popular")]) ∧
    (cell.fire firstOfRegulation island).1 = "island-judge" ∧
    (cell.fire firstOfRegulation islandDirect).2.value?.map (·.appoint.value?) = some (some
      [approved, .elect (.other "Asamblea Municipal del Poder Popular")]) ∧
    (cell.fire firstOfRegulation supreme).1 = "supreme-judge" ∧
    (cell.fire firstOfRegulation supremeDirect).2.value?.map (·.appoint.value?) = some (some
      [approved, .elect .legislature]) ∧
    (cell.fire firstOfRegulation supremeVice).1 = "supreme-vice-president" ∧
    (cell.fire firstOfRegulation supremeVice).2.value?.map (·.appoint.value?) = some (some [.elect
      .legislature]) ∧
    (cell.fire firstOfRegulation supremePresident).1 = "supreme-president" ∧
    (cell.fire firstOfRegulation supremePresident).2.value?.map (·.appoint.value?) = some (some
      [.elect .legislature]) ∧
    (cell.fire firstOfRegulation municipalExceptional).1 = "exceptional-situation" := by
  and_intros <;> rfl

/-- The day before the Ley No. 82/1997 is outside the cell. -/
theorem the_day_before_is_outside :
    (cell.standard { year := 1997, month := 12, day := 31 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1997, month := 12, day := 31 }).2 = true := by
  and_intros <;> rfl

/-- The Constitution of 2019 keeps the provincial assemblies for a time, so a judge is chosen as
before; the tenure rests on its article 150 too. -/
theorem the_constitution_keeps_the_assemblies :
    (cell.standard lastOf82Alone).2.value?.map (·.term) = some (.determined {} [a52]) ∧
    (cell.standard firstOfConstitution).1 = "municipal-judge" ∧
    (cell.standard firstOfConstitution).2.value?.map (·.term) = some (.determined {} [a52, c150]) ∧
    (cell.standard firstOfConstitution).2.value?.map (·.appoint.value?) = some (some [examined,
      approved, .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .consultation (.other
      "Presidente de la Asamblea Municipal del Poder Popular"), .elect (.other
      "Asamblea Provincial del Poder Popular")]) ∧
    (cell.standard lastOfAssemblies).2.value?.map (·.appoint.value?) = some (some [examined,
      approved, .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .consultation (.other
      "Presidente de la Asamblea Municipal del Poder Popular"), .elect (.other
      "Asamblea Provincial del Poder Popular")]) ∧
    (cell.standard lastOfAssemblies).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote (.other
      "Asamblea Provincial del Poder Popular") [overHalfOfCast] [overHalfOfAll]], .forCause
      [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote (.other
      "Asamblea Provincial del Poder Popular") [overHalfOfCast] [overHalfOfAll]]]) := by
  and_intros <;> rfl

/-- The provincial assemblies still elect and revoke under the law on the election of governors and
under those of 16 January 2020, until the day set for the governors to take office. -/
theorem the_assemblies_stay_until_february_2020 :
    (cell.standard firstOf127).1 = "municipal-judge" ∧
    (cell.standard firstOf127).2 = (cell.standard firstOfConstitution).2 ∧
    (cell.standard lastBefore131).2 = (cell.standard firstOfConstitution).2 ∧
    (cell.standard firstOf131).1 = "municipal-judge" ∧
    (cell.standard firstOf131).2 = (cell.standard firstOfConstitution).2 ∧
    (cell.standard lastOfAssemblies).1 = "municipal-judge" ∧
    (cell.standard lastOfAssemblies).2 = (cell.standard firstOfConstitution).2 ∧
    (cell.standard lastOfAssemblies).2.value?.map (·.confirm.value?) = some (some []) ∧
    isPartial (cell.standard lastOfAssemblies).2 = false := by
  and_intros <;> rfl

/-- From that day to the one before the mirror holds the agreement of 2020, who elects and revokes a
municipal judge is a gap; the competition and the tenure stay. -/
theorem who_elects_is_a_gap_until_march_2020 :
    (cell.standard firstOfGovernors).1 = "municipal-judge" ∧
    (cell.standard firstOfGovernors).2.value?.map (·.nominate.value?) = some (some
      (.application)) ∧
    (cell.standard firstOfGovernors).2.value?.map (·.appoint) = some (.undetermined [seated]) ∧
    (cell.standard firstOfGovernors).2.value?.map (·.confirm) = some (.undetermined [seated]) ∧
    (cell.standard firstOfGovernors).2.value?.map (·.remove) = some (.undetermined [seated]) ∧
    (cell.standard firstOfGovernors).2.value?.map (·.term.value?) = some (some {}) ∧
    isPartial (cell.standard firstOfGovernors).2 = true ∧
    (cell.standard lastBeforeAgreement).2 = (cell.standard firstOfGovernors).2 := by
  and_intros <;> rfl

/-- From the agreement of 2020 to the last day of the Ley No. 82 the Provincial Council elects and
removes a municipal judge, on the proposal of the President of the Supreme Court; the president of
the Municipal Assembly is still heard before the election. -/
theorem the_provincial_council_elects :
    (cell.standard firstOfAgreement).1 = "municipal-judge" ∧
    (cell.standard firstOfAgreement).2.value?.map (·.nominate.value?) = some (some (.application)) ∧
    (cell.standard firstOfAgreement).2.value?.map (·.appoint.value?) = some (some [examined,
      approved, .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .consultation (.other
      "Presidente de la Asamblea Municipal del Poder Popular"), .elect (.other
      "Consejo Provincial")]) ∧
    (cell.standard firstOfAgreement).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.standard firstOfAgreement).2.value?.map (·.term.value?) = some (some {}) ∧
    (cell.standard firstOfAgreement).2.value?.map (·.remove.value?) = some (some [.forCause
      [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote (.other
      "Consejo Provincial") [overHalfOfAll]]]) ∧
    (cell.standard lastOf82).2.value?.map (·.appoint.value?) = some (some [examined, approved,
      .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .consultation (.other
      "Presidente de la Asamblea Municipal del Poder Popular"), .elect (.other
      "Consejo Provincial")]) ∧
    (cell.standard lastOf82).2.value?.map (·.remove.value?) = some (some [.forCause [.initiative
      [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote (.other
      "Consejo Provincial") [overHalfOfAll]]]) ∧
    isPartial (cell.standard lastOf82).2 = false := by
  and_intros <;> rfl

/-- The Governing Council of the Supreme Court elects from the first day of the Ley No. 140. -/
theorem the_council_elects_from_2022 :
    (cell.standard firstOf140).1 = "professional-judge" ∧
    (cell.standard firstOf140).2.value?.map (·.appoint.value?) = some (some [examined, .initiative
      [.actor (.other
      "Consejo de Gobierno del Tribunal Provincial Popular")], .elect .judicialCouncil]) ∧
    (cell.standard firstOf140).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .consultation (.other
      "Presidente del Tribunal Provincial Popular"), .vote .judicialCouncil [overHalfOfCast]
      [allOfThem]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote .judicialCouncil [overHalfOfCast]
      [allOfThem]], .forCause [.consultation (.other "Presidente del Tribunal Supremo Popular"),
      .consultation (.other "Presidente del Tribunal Provincial Popular"), .consultation (.other
      "organización sindical"), .vote .judicialCouncil [overHalfOfCast] [allOfThem]]]) ∧
    isPartial (cell.standard firstOf140).2 = false := by
  and_intros <;> rfl

/-- A municipal judge chosen without the competition is proposed by the President of the Supreme
Court until 2021, and by the provincial court's council from 2022. -/
theorem without_the_competition :
    (cell.fire firstOf82 municipalDirect).1 = "without-competition" ∧
    (cell.fire firstOf82 municipalDirect).2.value?.map (·.nominate.value?) = some (some (.only
      [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOf82 municipalDirect).2.value?.map (·.appoint.value?) = some (some [.decision
      .judicialCouncil, .consultation (.other
      "Presidente de la Asamblea Municipal del Poder Popular"), .elect (.other
      "Asamblea Provincial del Poder Popular")]) ∧
    (cell.fire firstOfConstitution municipalDirect).1 = "without-competition" ∧
    (cell.fire firstOfConstitution municipalDirect).2.value?.map (·.appoint.value?) = some (some
      [approved, .consultation (.other
      "Presidente de la Asamblea Municipal del Poder Popular"), .elect (.other
      "Asamblea Provincial del Poder Popular")]) ∧
    (cell.fire firstOf127 municipalDirect).1 = "without-competition" ∧
    (cell.fire firstOf127 municipalDirect).2 = (cell.fire firstOfConstitution municipalDirect).2 ∧
    (cell.fire lastOfAssemblies municipalDirect).1 = "without-competition" ∧
    (cell.fire lastOfAssemblies municipalDirect).2 =
      (cell.fire firstOfConstitution municipalDirect).2 ∧
    (cell.fire firstOfGovernors municipalDirect).1 = "without-competition" ∧
    (cell.fire firstOfGovernors municipalDirect).2.value?.map (·.nominate.value?) = some (some
      (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOfGovernors municipalDirect).2.value?.map (·.appoint) = some (.undetermined
      [seated]) ∧
    (cell.fire firstOfGovernors municipalDirect).2.value?.map (·.confirm) = some (.undetermined
      [seated]) ∧
    (cell.fire firstOfGovernors municipalDirect).2.value?.map (·.remove) = some (.undetermined
      [seated]) ∧
    (cell.fire firstOfAgreement municipalDirect).1 = "without-competition" ∧
    (cell.fire firstOfAgreement municipalDirect).2.value?.map (·.nominate.value?) = some (some
      (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOfAgreement municipalDirect).2.value?.map (·.appoint.value?) = some (some
      [approved, .consultation (.other
      "Presidente de la Asamblea Municipal del Poder Popular"), .elect (.other
      "Consejo Provincial")]) ∧
    (cell.fire firstOfAgreement municipalDirect).2.value?.map (·.remove.value?) = some (some
      [.forCause [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote
      (.other "Consejo Provincial") [overHalfOfAll]]]) ∧
    (cell.fire firstOf140 municipalDirect).1 = "without-competition" ∧
    (cell.fire firstOf140 municipalDirect).2.value?.map (·.nominate.value?) = some (some (.only
      [.actor (.other "Consejo de Gobierno del Tribunal Provincial Popular")])) ∧
    (cell.fire firstOf140 municipalDirect).2.value?.map (·.appoint.value?) = some (some [.elect
      .judicialCouncil]) := by
  and_intros <;> rfl

/-- Until 2021 a judge of a provincial court is elected by the body that elects a municipal one, but
the president of the Municipal Assembly is not heard. -/
theorem a_provincial_judge_until_2021 :
    (cell.fire firstOf82 provincial).1 = "provincial-judge" ∧
    (cell.fire firstOf82 provincial).2.value?.map (·.nominate.value?) = some (some (.application)) ∧
    (cell.fire firstOf82 provincial).2.value?.map (·.appoint) = some (.undetermined
      [regulationOf1990]) ∧
    (cell.fire firstOf82 provincialDirect).2.value?.map (·.nominate.value?) = some (some (.only
      [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOf82 provincialDirect).2.value?.map (·.appoint.value?) = some (some [.decision
      .judicialCouncil, .elect (.other "Asamblea Provincial del Poder Popular")]) ∧
    (cell.fire firstOfConstitution provincial).1 = "provincial-judge" ∧
    (cell.fire firstOfConstitution provincial).2.value?.map (·.appoint.value?) = some (some
      [examined, approved, .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect (.other
      "Asamblea Provincial del Poder Popular")]) ∧
    (cell.fire firstOf127 provincial).1 = "provincial-judge" ∧
    (cell.fire firstOf127 provincial).2 = (cell.fire firstOfConstitution provincial).2 ∧
    (cell.fire lastOfAssemblies provincial).1 = "provincial-judge" ∧
    (cell.fire lastOfAssemblies provincial).2 = (cell.fire firstOfConstitution provincial).2 ∧
    (cell.fire lastOfAssemblies provincialDirect).2.value?.map (·.appoint.value?) = some (some
      [approved, .elect (.other "Asamblea Provincial del Poder Popular")]) ∧
    (cell.fire firstOfGovernors provincial).1 = "provincial-judge" ∧
    (cell.fire firstOfGovernors provincial).2.value?.map (·.nominate.value?) = some (some
      (.application)) ∧
    (cell.fire firstOfGovernors provincialDirect).2.value?.map (·.nominate.value?) = some (some
      (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOfGovernors provincial).2.value?.map (·.appoint) = some (.undetermined
      [seated]) ∧
    (cell.fire firstOfGovernors provincial).2.value?.map (·.confirm) = some (.undetermined
      [seated]) ∧
    (cell.fire firstOfGovernors provincial).2.value?.map (·.remove) = some (.undetermined
      [seated]) ∧
    (cell.fire firstOfAgreement provincial).1 = "provincial-judge" ∧
    (cell.fire firstOfAgreement provincial).2.value?.map (·.nominate.value?) = some (some
      (.application)) ∧
    (cell.fire firstOfAgreement provincial).2.value?.map (·.appoint.value?) = some (some
      [examined, approved, .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect (.other "Consejo Provincial")]) ∧
    (cell.fire firstOfAgreement provincialDirect).2.value?.map (·.nominate.value?) = some (some
      (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOfAgreement provincialDirect).2.value?.map (·.appoint.value?) = some (some
      [approved, .elect (.other "Consejo Provincial")]) ∧
    (cell.fire firstOfAgreement provincial).2.value?.map (·.remove.value?) = some (some [.forCause
      [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote (.other
      "Consejo Provincial") [overHalfOfAll]]]) := by
  and_intros <;> rfl

/-- From 2022 a judge of a provincial court is chosen as a municipal one, with the competition and
without it. -/
theorem a_provincial_judge_from_2022 :
    (cell.fire firstOf140 provincial).1 = "professional-judge" ∧
    (cell.fire firstOf140 provincial).2.value?.map (·.appoint.value?) = some (some [examined,
      .initiative [.actor (.other
      "Consejo de Gobierno del Tribunal Provincial Popular")], .elect .judicialCouncil]) ∧
    (cell.fire firstOf140 provincialDirect).1 = "without-competition" ∧
    (cell.fire firstOf140 islandDirect).1 = "without-competition" := by
  and_intros <;> rfl

/-- The heads of a provincial court need no competition until 2021. From 2022 the President of the
Supreme Court proposes them, after hearing the provincial court's council. -/
theorem the_head_of_a_provincial_court :
    (cell.fire firstOf82 provincialHead).1 = "provincial-head" ∧
    (cell.fire firstOf82 provincialHead).2.value?.map (·.nominate.value?) = some (some (.only
      [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOf82 provincialHead).2.value?.map (·.appoint.value?) = some (some [.decision
      .judicialCouncil, .elect (.other "Asamblea Provincial del Poder Popular")]) ∧
    (cell.fire firstOfConstitution provincialHead).1 = "provincial-head" ∧
    (cell.fire firstOfConstitution provincialHead).2.value?.map (·.appoint.value?) = some (some
      [approved, .elect (.other "Asamblea Provincial del Poder Popular")]) ∧
    (cell.fire firstOf127 provincialHead).1 = "provincial-head" ∧
    (cell.fire firstOf127 provincialHead).2 = (cell.fire firstOfConstitution provincialHead).2 ∧
    (cell.fire lastOfAssemblies provincialHead).1 = "provincial-head" ∧
    (cell.fire lastOfAssemblies provincialHead).2 =
      (cell.fire firstOfConstitution provincialHead).2 ∧
    (cell.fire firstOfGovernors provincialHead).1 = "provincial-head" ∧
    (cell.fire firstOfGovernors provincialHead).2.value?.map (·.nominate.value?) = some (some
      (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOfGovernors provincialHead).2.value?.map (·.appoint) = some (.undetermined
      [seated]) ∧
    (cell.fire firstOfGovernors provincialHead).2.value?.map (·.confirm) = some (.undetermined
      [seated]) ∧
    (cell.fire firstOfGovernors provincialHead).2.value?.map (·.remove) = some (.undetermined
      [seated]) ∧
    (cell.fire firstOfAgreement provincialHead).1 = "provincial-head" ∧
    (cell.fire firstOfAgreement provincialHead).2.value?.map (·.nominate.value?) = some (some
      (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOfAgreement provincialHead).2.value?.map (·.appoint.value?) = some (some
      [approved, .elect (.other "Consejo Provincial")]) ∧
    (cell.fire firstOfAgreement provincialHead).2.value?.map (·.remove.value?) = some (some
      [.forCause [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote
      (.other "Consejo Provincial") [overHalfOfAll]]]) ∧
    (cell.fire firstOf140 provincialHead).1 = "provincial-head" ∧
    (cell.fire firstOf140 provincialHead).2.value?.map (·.nominate.value?) = some (some
      (.application)) ∧
    (cell.fire firstOf140 provincialHead).2.value?.map (·.appoint.value?) = some (some
      [examined, .consultation (.other
      "Consejo de Gobierno del Tribunal Provincial Popular"), .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect .judicialCouncil]) ∧
    (cell.fire firstOf140 provincialHeadDirect).2.value?.map (·.nominate.value?) = some (some
      (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOf140 provincialHeadDirect).2.value?.map (·.appoint.value?) = some (some
      [.consultation (.other "Consejo de Gobierno del Tribunal Provincial Popular"), .elect
      .judicialCouncil]) := by
  and_intros <;> rfl

/-- The Municipal Assembly of Isla de la Juventud elects its judges until 2021, also while who
elects the others is a gap and under the agreement of 2020. From 2022 they are chosen as any other
judge, but for the heads of the island's court. -/
theorem a_judge_of_the_island :
    (cell.fire firstOf82 island).1 = "island-judge" ∧
    (cell.fire firstOf82 island).2.value?.map (·.nominate.value?) = some (some (.application)) ∧
    (cell.fire firstOf82 island).2.value?.map (·.appoint) = some (.undetermined
      [regulationOf1990]) ∧
    (cell.fire firstOf82 islandDirect).2.value?.map (·.nominate.value?) = some (some (.only
      [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOf82 islandDirect).2.value?.map (·.appoint.value?) = some (some [.decision
      .judicialCouncil, .elect (.other "Asamblea Municipal del Poder Popular")]) ∧
    (cell.fire firstOfConstitution island).1 = "island-judge" ∧
    (cell.fire firstOf127 island).1 = "island-judge" ∧
    (cell.fire firstOf127 island).2.value?.map (·.appoint.value?) = some (some [examined, approved,
      .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect (.other
      "Asamblea Municipal del Poder Popular")]) ∧
    (cell.fire firstOf131 island).1 = "island-judge" ∧
    (cell.fire firstOfGovernors island).1 = "island-judge" ∧
    (cell.fire firstOfGovernors island).2 = (cell.fire firstOf131 island).2 ∧
    (cell.fire firstOfAgreement island).1 = "island-judge" ∧
    (cell.fire lastOf82 island).2.value?.map (·.appoint.value?) = some (some [examined, approved,
      .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect (.other
      "Asamblea Municipal del Poder Popular")]) ∧
    isPartial (cell.fire lastOf82 island).2 = false ∧
    (cell.fire firstOf140 island).1 = "professional-judge" := by
  and_intros <;> rfl

/-- The heads of the island's court are elected as its judges until 2021. From 2022 the rules of the
provincial courts apply to that court, so its heads are chosen and removed as those of a provincial
court: the President of the Supreme Court proposes them, after hearing the court's council. -/
theorem the_head_of_the_islands_court :
    (cell.fire firstOf82 islandHead).1 = "island-judge" ∧
    (cell.fire firstOfConstitution islandHead).1 = "island-judge" ∧
    (cell.fire firstOf127 islandHead).1 = "island-judge" ∧
    (cell.fire firstOf131 islandHead).1 = "island-judge" ∧
    (cell.fire firstOfGovernors islandHead).1 = "island-judge" ∧
    (cell.fire firstOfAgreement islandHead).1 = "island-judge" ∧
    (cell.fire lastOf82 islandHead).1 = "island-judge" ∧
    (cell.fire lastOf82 islandHead).2.value?.map (·.nominate.value?) = some (some
      (.application)) ∧
    (cell.fire lastOf82 islandHead).2.value?.map (·.appoint.value?) = some (some [examined,
      approved, .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect (.other
      "Asamblea Municipal del Poder Popular")]) ∧
    (cell.fire firstOf140 islandHead).1 = "island-head" ∧
    (cell.fire firstOf140 islandHead).2.value?.map (·.nominate.value?) = some (some
      (.application)) ∧
    (cell.fire firstOf140 islandHead).2.value?.map (·.appoint.value?) = some (some
      [examined, .consultation (.other
      "Consejo de Gobierno del Tribunal Provincial Popular"), .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect .judicialCouncil]) ∧
    (cell.fire firstOf140 islandHead).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire firstOf140 islandHead).2.value?.map (·.term.value?) = some (some {}) ∧
    (cell.fire firstOf140 islandHead).2.value?.map (·.remove.value?) =
      (cell.fire firstOf140 provincialHead).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOf140 islandHeadDirect).1 = "island-head" ∧
    (cell.fire firstOf140 islandHeadDirect).2.value?.map (·.nominate.value?) = some (some
      (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOf140 islandHeadDirect).2.value?.map (·.appoint.value?) = some (some
      [.consultation (.other "Consejo de Gobierno del Tribunal Provincial Popular"), .elect
      .judicialCouncil]) ∧
    (cell.fire firstOf140 islandHeadExceptional).1 = "exceptional-situation" := by
  and_intros <;> rfl

/-- The Municipal Assembly decides by more than half of the delegates present: by its Reglamento of
1995 until 15 January 2020, and by the Ley No. 132/2019 from the next day. -/
theorem how_the_island_votes_to_revoke :
    (cell.fire firstOf82 island).2.value?.map (·.remove.value?) =
      (cell.fire lastOf82Alone island).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOf97 island).2.value?.map (·.remove.value?) =
      (cell.fire lastOf82Alone island).2.value?.map (·.remove.value?) ∧
    (cell.fire lastOf82Alone island).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote (.other
      "Asamblea Municipal del Poder Popular") [overHalfOfPresent] [overHalfOfAll]], .forCause
      [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote (.other
      "Asamblea Municipal del Poder Popular") [overHalfOfPresent] [overHalfOfAll]]]) ∧
    (cell.fire firstOfConstitution island).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote (.other
      "Asamblea Municipal del Poder Popular") [overHalfOfPresent] [overHalfOfAll]], .forCause
      [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote (.other
      "Asamblea Municipal del Poder Popular") [overHalfOfPresent] [overHalfOfAll]]]) ∧
    (cell.fire lastBefore131 island).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote (.other
      "Asamblea Municipal del Poder Popular") [overHalfOfPresent] [overHalfOfAll]], .forCause
      [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote (.other
      "Asamblea Municipal del Poder Popular") [overHalfOfPresent] [overHalfOfAll]]]) ∧
    (cell.fire firstOf131 island).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote (.other
      "Asamblea Municipal del Poder Popular") [overHalfOfPresent] [overHalfOfAll]], .forCause
      [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote (.other
      "Asamblea Municipal del Poder Popular") [overHalfOfPresent] [overHalfOfAll]]]) ∧
    (cell.fire firstOfAgreement island).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote (.other
      "Asamblea Municipal del Poder Popular") [overHalfOfPresent] [overHalfOfAll]], .forCause
      [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote (.other
      "Asamblea Municipal del Poder Popular") [overHalfOfPresent] [overHalfOfAll]]]) := by
  and_intros <;> rfl

/-- The National Assembly elects the judges of the Supreme Court on the proposal of its President,
before and after 2022. -/
theorem a_judge_of_the_supreme_court :
    (cell.fire firstOf82 supreme).1 = "supreme-judge" ∧
    (cell.fire firstOf82 supreme).2.value?.map (·.nominate.value?) = some (some (.application)) ∧
    (cell.fire firstOf82 supreme).2.value?.map (·.appoint) = some (.undetermined
      [regulationOf1990]) ∧
    (cell.fire firstOf82 supremeDirect).2.value?.map (·.nominate.value?) = some (some (.only
      [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOf82 supremeDirect).2.value?.map (·.appoint.value?) = some (some [.decision
      .judicialCouncil, .elect .legislature]) ∧
    (cell.fire firstOfConstitution supreme).1 = "supreme-judge" ∧
    (cell.fire firstOfConstitution supreme).2.value?.map (·.appoint.value?) = some (some
      [examined, approved, .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect .legislature]) ∧
    (cell.fire firstOf127 supreme).1 = "supreme-judge" ∧
    isPartial (cell.fire firstOf127 supreme).2 = false ∧
    (cell.fire firstOf131 supreme).1 = "supreme-judge" ∧
    (cell.fire firstOfGovernors supreme).1 = "supreme-judge" ∧
    (cell.fire firstOfGovernors supreme).2 = (cell.fire firstOf131 supreme).2 ∧
    (cell.fire firstOfAgreement supreme).1 = "supreme-judge" ∧
    (cell.fire firstOfAgreement supreme).2.value?.map (·.appoint.value?) = some (some
      [examined, approved, .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect .legislature]) ∧
    (cell.fire firstOf131 supremeDirect).2.value?.map (·.appoint.value?) = some (some
      [approved, .elect .legislature]) ∧
    (cell.fire firstOf140 supreme).1 = "supreme-judge" ∧
    (cell.fire firstOf140 supreme).2.value?.map (·.nominate.value?) = some (some (.application)) ∧
    (cell.fire firstOf140 supreme).2.value?.map (·.appoint.value?) = some (some [examined, .vote
      .judicialCouncil [overHalfOfCast] [allOfThem], .initiative [.actor
      (.other "Presidente del Tribunal Supremo Popular")], .elect .legislature]) ∧
    (cell.fire firstOf140 supremeDirect).2.value?.map (·.nominate.value?) = some (some (.only
      [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOf140 supremeDirect).2.value?.map (·.appoint.value?) = some (some [.vote
      .judicialCouncil [overHalfOfCast] [allOfThem], .elect .legislature]) := by
  and_intros <;> rfl

/-- Between the Assembly's sessions the Consejo de Estado elects the judges of the Supreme Court,
from the first day of the Constitution of 2019. Until the day before, who elects them then is left
to a person, for each post; who proposes them is not. -/
theorem the_consejo_de_estado_elects_between_sessions :
    (cell.fire firstOf82 supremeRecess).2.value?.map (·.appoint) = some (.undetermined
      [regulationOf1990, councilElects]) ∧
    (cell.fire firstOf82 supremeDirectRecess).2.value?.map (·.appoint) = some (.undetermined
      [councilElects]) ∧
    (cell.fire firstOf82 supremeViceRecess).2.value?.map (·.appoint) = some (.undetermined
      [councilElects]) ∧
    (cell.fire firstOf82 supremePresidentRecess).2.value?.map (·.appoint) = some (.undetermined
      [councilElects]) ∧
    (cell.fire firstOfRegulation supremeRecess).2.value?.map (·.appoint) = some (.undetermined
      [councilElects]) ∧
    (cell.fire lastOf82Alone supremeRecess).1 = "supreme-judge" ∧
    (cell.fire lastOf82Alone supremeRecess).2.value?.map (·.appoint) = some (.undetermined
      [councilElects]) ∧
    (cell.fire lastOf82Alone supremeRecess).2.value?.map (·.nominate.value?) = some (some
      (.application)) ∧
    (cell.fire lastOf82Alone supreme).2.value?.map (·.appoint.value?) = some (some
      [examined, approved, .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect .legislature]) ∧
    (cell.fire lastOf82Alone supremeDirectRecess).2.value?.map (·.appoint) = some (.undetermined
      [councilElects]) ∧
    (cell.fire lastOf82Alone supremeViceRecess).2.value?.map (·.appoint) = some (.undetermined
      [councilElects]) ∧
    (cell.fire lastOf82Alone supremePresidentRecess).2.value?.map (·.appoint) = some
      (.undetermined [councilElects]) ∧
    (cell.fire firstOfConstitution supremeRecess).2.value?.map (·.appoint.value?) = some (some
      [examined, approved, .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect (.other "Consejo de Estado")]) ∧
    (cell.fire firstOfConstitution supremeDirectRecess).2.value?.map (·.appoint.value?) = some
      (some [approved, .elect (.other "Consejo de Estado")]) ∧
    (cell.fire firstOf131 supremeRecess).2.value?.map (·.appoint.value?) = some (some
      [examined, approved, .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect (.other "Consejo de Estado")]) ∧
    (cell.fire firstOf140 supremeRecess).2.value?.map (·.appoint.value?) = some (some
      [examined, .vote .judicialCouncil [overHalfOfCast] [allOfThem],
      .initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .elect (.other
      "Consejo de Estado")]) ∧
    (cell.fire firstOf140 supremeDirectRecess).2.value?.map (·.appoint.value?) = some (some [.vote
      .judicialCouncil [overHalfOfCast] [allOfThem], .elect (.other "Consejo de Estado")]) := by
  and_intros <;> rfl

/-- The body that elects revokes. Whether that is the Assembly alone is left to a person until 9
April 2019; from the next day it is also the Consejo de Estado. The majority is of the votes cast
until 15 January 2020, and of the valid votes after. From 2022 the Governing Council may also
promote a revocation for a loss of capacity. -/
theorem how_a_supreme_court_judge_is_removed :
    (cell.fire firstOf82 supreme).2.value?.map (·.remove) = some (.undetermined
      [councilRevokes]) ∧
    (cell.fire lastOf82Alone supreme).2.value?.map (·.remove) = some (.undetermined
      [councilRevokes]) ∧
    (cell.fire lastOf82Alone supremeVice).2.value?.map (·.remove) = some (.undetermined
      [councilRevokes]) ∧
    (cell.fire firstOfConstitution supreme).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote .legislature
      [overHalfOfCast] [overHalfOfAll]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote .legislature [overHalfOfCast]
      [overHalfOfAll]], .forCause [.consultation (.other
      "Presidente del Tribunal Supremo Popular"), .vote (.other "Consejo de Estado")
      [overHalfOfAll]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote (.other "Consejo de Estado")
      [overHalfOfAll]]]) ∧
    (cell.fire lastBefore131 supreme).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote .legislature
      [overHalfOfCast] [overHalfOfAll]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote .legislature [overHalfOfCast]
      [overHalfOfAll]], .forCause [.consultation (.other
      "Presidente del Tribunal Supremo Popular"), .vote (.other "Consejo de Estado")
      [overHalfOfAll]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote (.other "Consejo de Estado")
      [overHalfOfAll]]]) ∧
    (cell.fire firstOf131 supreme).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote .legislature
      [overHalfOfValid] [overHalfOfAll]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote .legislature [overHalfOfValid]
      [overHalfOfAll]], .forCause [.consultation (.other
      "Presidente del Tribunal Supremo Popular"), .vote (.other "Consejo de Estado")
      [overHalfOfAll]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote (.other "Consejo de Estado")
      [overHalfOfAll]]]) ∧
    (cell.fire lastOf82 supreme).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote .legislature
      [overHalfOfValid] [overHalfOfAll]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote .legislature [overHalfOfValid]
      [overHalfOfAll]], .forCause [.consultation (.other
      "Presidente del Tribunal Supremo Popular"), .vote (.other "Consejo de Estado")
      [overHalfOfAll]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote (.other "Consejo de Estado")
      [overHalfOfAll]]]) ∧
    (cell.fire firstOf140 supreme).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote .legislature
      [overHalfOfValid] [overHalfOfAll]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote .legislature [overHalfOfValid]
      [overHalfOfAll]], .forCause [.consultation (.other "organización sindical"), .initiative
      [.actor .judicialCouncil], .vote .legislature [overHalfOfValid] [overHalfOfAll]], .forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote (.other
      "Consejo de Estado") [overHalfOfAll]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote (.other "Consejo de Estado")
      [overHalfOfAll]], .forCause [.consultation (.other "organización sindical"), .initiative
      [.actor .judicialCouncil], .vote (.other "Consejo de Estado") [overHalfOfAll]]]) ∧
    (cell.fire firstOf140 supremeVice).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote .legislature
      [overHalfOfValid] [overHalfOfAll]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote .legislature [overHalfOfValid]
      [overHalfOfAll]], .forCause [.consultation (.other "organización sindical"), .initiative
      [.actor .judicialCouncil], .vote .legislature [overHalfOfValid] [overHalfOfAll]], .forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote (.other
      "Consejo de Estado") [overHalfOfAll]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote (.other "Consejo de Estado")
      [overHalfOfAll]], .forCause [.consultation (.other "organización sindical"), .initiative
      [.actor .judicialCouncil], .vote (.other "Consejo de Estado") [overHalfOfAll]]]) := by
  and_intros <;> rfl

/-- Who proposes a vice-president of the Supreme Court is left to a person from the Constitution of
2019 to the end of 2021. -/
theorem a_vice_president_of_the_supreme_court :
    (cell.fire lastOf82Alone supremeVice).1 = "supreme-vice-president" ∧
    (cell.fire lastOf82Alone supremeVice).2.value?.map (·.nominate.value?) = some (some (.only
      [.actor .headOfState])) ∧
    (cell.fire lastOf82Alone supremeVice).2.value?.map (·.appoint.value?) = some (some [.elect
      .legislature]) ∧
    (cell.fire firstOfConstitution supremeVice).1 = "supreme-vice-president" ∧
    (cell.fire firstOfConstitution supremeVice).2.value?.map (·.nominate) = some (.undetermined
      [proposer]) ∧
    (cell.fire firstOfConstitution supremeVice).2.value?.map (·.appoint.value?) = some (some
      [.elect .legislature]) ∧
    (cell.fire firstOfConstitution supremeViceRecess).2.value?.map (·.appoint.value?) = some (some
      [.elect (.other "Consejo de Estado")]) ∧
    (cell.fire firstOf127 supremeVice).1 = "supreme-vice-president" ∧
    (cell.fire firstOf131 supremeVice).1 = "supreme-vice-president" ∧
    (cell.fire firstOfGovernors supremeVice).1 = "supreme-vice-president" ∧
    (cell.fire firstOfGovernors supremeVice).2 = (cell.fire firstOf131 supremeVice).2 ∧
    (cell.fire firstOfAgreement supremeVice).1 = "supreme-vice-president" ∧
    (cell.fire firstOfAgreement supremeVice).2.value?.map (·.appoint.value?) = some (some [.elect
      .legislature]) ∧
    (cell.fire lastOf82 supremeVice).2.value?.map (·.nominate) = some (.undetermined [proposer]) ∧
    (cell.fire lastOf82 supremeViceRecess).2.value?.map (·.appoint.value?) = some (some [.elect
      (.other "Consejo de Estado")]) ∧
    (cell.fire firstOf140 supremeVice).1 = "supreme-vice-president" ∧
    (cell.fire firstOf140 supremeVice).2.value?.map (·.nominate.value?) = some (some (.only
      [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOf140 supremeVice).2.value?.map (·.appoint.value?) = some (some [.vote
      .judicialCouncil [overHalfOfCast] [allOfThem], .elect .legislature]) ∧
    (cell.fire firstOf140 supremeViceRecess).2.value?.map (·.appoint.value?) = some (some [.vote
      .judicialCouncil [overHalfOfCast] [allOfThem], .elect (.other "Consejo de Estado")]) := by
  and_intros <;> rfl

/-- The Assembly elects the President of the Supreme Court, on the proposal of the head of state,
who until 9 April 2019 is the president of the Consejo de Estado, also when it is not in session,
since the Consejo de Estado may only suspend the holder. When the Assembly revokes that office on
its own motion, it hears the holder. From 2022 the removal is left to a person. -/
theorem the_president_of_the_supreme_court :
    (cell.fire lastOf82Alone supremePresident).1 = "supreme-president" ∧
    (cell.fire lastOf82Alone supremePresident).2.value?.map (·.nominate.value?) = some (some
      (.only [.actor .headOfState])) ∧
    (cell.fire lastOf82Alone supremePresident).2.value?.map (·.remove.value?) =
      (cell.fire lastOf82Alone supreme).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfConstitution supremePresident).1 = "supreme-president" ∧
    (cell.fire firstOfConstitution supremePresident).2.value?.map (·.nominate.value?) = some (some
      (.only [.actor .headOfState])) ∧
    (cell.fire firstOfConstitution supremePresidentRecess).2.value?.map (·.appoint.value?) = some
      (some [.elect .legislature]) ∧
    (cell.fire firstOf127 supremePresident).1 = "supreme-president" ∧
    (cell.fire firstOf127 supremePresident).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote .legislature
      [overHalfOfCast] [overHalfOfAll]], .forCause [.initiative [.actor
      .headOfState], .vote .legislature [overHalfOfCast] [overHalfOfAll]]]) ∧
    (cell.fire firstOf131 supremePresident).1 = "supreme-president" ∧
    (cell.fire firstOfGovernors supremePresident).1 = "supreme-president" ∧
    (cell.fire firstOfGovernors supremePresident).2 = (cell.fire firstOf131 supremePresident).2 ∧
    (cell.fire firstOfAgreement supremePresident).1 = "supreme-president" ∧
    (cell.fire firstOfAgreement supremePresident).2.value?.map (·.appoint.value?) = some (some
      [.elect .legislature]) ∧
    (cell.fire firstOf131 supremePresident).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote .legislature
      [overHalfOfValid] [overHalfOfAll]], .forCause [.initiative [.actor
      .headOfState], .vote .legislature [overHalfOfValid] [overHalfOfAll]]]) ∧
    (cell.fire firstOf140 supremePresident).1 = "supreme-president" ∧
    (cell.fire firstOf140 supremePresident).2.value?.map (·.nominate.value?) = some (some (.only
      [.actor .headOfState])) ∧
    (cell.fire firstOf140 supremePresident).2.value?.map (·.appoint.value?) = some (some [.elect
      .legislature]) ∧
    (cell.fire firstOf140 supremePresident).2.value?.map (·.remove) = some (.undetermined
      [chiefRemoval]) ∧
    (cell.fire day2026 supremePresident).2.value?.map (·.remove) = some (.undetermined
      [chiefRemovalByRules]) := by
  and_intros <;> rfl

/-- From 1 to 18 January 2022 the removal in a revocation begun before that year is left to a
person, whatever the post. -/
theorem a_revocation_begun_before_2022 :
    (cell.fire firstOf140 municipalEarlier).1 = "earlier-revocation" ∧
    (cell.fire firstOf140 municipalEarlier).2.value?.map (·.remove) = some (.undetermined
      [earlierRevocation]) ∧
    (cell.fire firstOf140 provincialEarlier).1 = "earlier-revocation" ∧
    (cell.fire firstOf140 provincialEarlier).2.value?.map (·.remove) = some (.undetermined
      [earlierRevocation]) ∧
    (cell.fire firstOf140 islandEarlier).1 = "earlier-revocation" ∧
    (cell.fire firstOf140 islandEarlier).2.value?.map (·.remove) = some (.undetermined
      [earlierRevocation]) ∧
    (cell.fire firstOf140 municipalDirectEarlier).1 = "without-competition" ∧
    (cell.fire firstOf140 municipalDirectEarlier).2.value?.map (·.remove) = some (.undetermined
      [earlierRevocation]) ∧
    (cell.fire firstOf140 provincialHeadEarlier).1 = "provincial-head" ∧
    (cell.fire firstOf140 provincialHeadEarlier).2.value?.map (·.remove) = some (.undetermined
      [earlierRevocation]) ∧
    (cell.fire firstOf140 islandHeadEarlier).1 = "island-head" ∧
    (cell.fire firstOf140 islandHeadEarlier).2.value?.map (·.remove) = some (.undetermined
      [earlierRevocation]) ∧
    (cell.fire firstOf140 supremeEarlier).1 = "supreme-judge" ∧
    (cell.fire firstOf140 supremeEarlier).2.value?.map (·.remove) = some (.undetermined
      [earlierRevocation]) ∧
    (cell.fire firstOf140 supremeViceEarlier).1 = "supreme-vice-president" ∧
    (cell.fire firstOf140 supremeViceEarlier).2.value?.map (·.remove) = some (.undetermined
      [earlierRevocation]) ∧
    (cell.fire firstOf140 supremePresidentEarlier).2.value?.map (·.remove) = some
      (.undetermined [chiefRemoval, earlierRevocation]) ∧
    (cell.fire lastBeforeRules municipalEarlier).2.value?.map (·.remove) = some (.undetermined
      [earlierRevocation]) := by
  and_intros <;> rfl

/-- The commission of the provincial court evaluates each proposal to elect a judge of a municipal
or provincial court, its head too, and that of the Supreme Court each proposal of a magistrate, but
not that of the court's President. The day before no commission does. -/
theorem the_commission_evaluates_each_proposal :
    (cell.fire firstOfRules provincialHead).2.value?.map (·.appoint.value?) = some (some
      [examined, .consultation (.other
      "Consejo de Gobierno del Tribunal Provincial Popular"), .consultation (.other
      "Comisión de Cuadros del Tribunal Provincial Popular"), .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect .judicialCouncil]) ∧
    (cell.fire firstOfRules municipalDirect).2.value?.map (·.appoint.value?) = some (some
      [.consultation (.other "Comisión de Cuadros del Tribunal Provincial Popular"),
      .elect .judicialCouncil]) ∧
    (cell.fire firstOfRules islandHead).2.value?.map (·.appoint.value?) =
      (cell.fire firstOfRules provincialHead).2.value?.map (·.appoint.value?) ∧
    (cell.fire firstOfRules supreme).2.value?.map (·.appoint.value?) = some (some [examined, .vote
      .judicialCouncil [overHalfOfCast] [allOfThem], .consultation (.other
      "Comisión de Cuadros del Tribunal Supremo Popular"), .initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .elect .legislature]) ∧
    (cell.fire firstOfRules supremeVice).2.value?.map (·.appoint.value?) = some (some [.vote
      .judicialCouncil [overHalfOfCast] [allOfThem], .consultation (.other
      "Comisión de Cuadros del Tribunal Supremo Popular"), .elect .legislature]) ∧
    (cell.fire firstOfRules supremePresident).2.value?.map (·.appoint.value?) = some (some [.elect
      .legislature]) ∧
    (cell.standard lastBeforeRules).2.value?.map (·.appoint.value?) = some (some [examined,
      .initiative [.actor (.other
      "Consejo de Gobierno del Tribunal Provincial Popular")], .elect .judicialCouncil]) := by
  and_intros <;> rfl

/-- From 19 January 2022 the Governing Council decides to ask for the revocation of a magistrate,
and the court's President sends the request. The day before that President asks alone. -/
theorem how_a_magistrate_is_revoked_since_the_regulation :
    (cell.fire firstOfRules supreme).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote .legislature
      [overHalfOfValid] [overHalfOfAll]], .forCause [.vote .judicialCouncil [overHalfOfCast]
      [allOfThem], .initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote
      .legislature [overHalfOfValid] [overHalfOfAll]], .forCause [.consultation (.other
      "organización sindical"), .vote .judicialCouncil [overHalfOfCast] [allOfThem], .initiative
      [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote .legislature
      [overHalfOfValid] [overHalfOfAll]], .forCause [.consultation (.other
      "Presidente del Tribunal Supremo Popular"), .vote (.other "Consejo de Estado")
      [overHalfOfAll]], .forCause [.vote .judicialCouncil [overHalfOfCast] [allOfThem], .initiative
      [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote (.other
      "Consejo de Estado") [overHalfOfAll]], .forCause [.consultation (.other
      "organización sindical"), .vote .judicialCouncil [overHalfOfCast] [allOfThem], .initiative
      [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote (.other
      "Consejo de Estado") [overHalfOfAll]]]) ∧
    (cell.fire lastBeforeRules supreme).2.value?.map (·.remove.value?) =
      (cell.fire firstOf140 supreme).2.value?.map (·.remove.value?) := by
  and_intros <;> rfl

/-- Where the judge holds a post of direction, the commission is heard before the council that
approves or decides the proposal. The day before the fact changes nothing. -/
theorem a_post_of_direction :
    (cell.fire firstOfRules municipalPresident).1 = "post-of-direction" ∧
    (cell.fire firstOfRules municipalPresident).2.value?.map (·.remove.value?) = some (some
      [.forCause [.consultation (.other "Presidente del Tribunal Supremo Popular"), .consultation
      (.other "Presidente del Tribunal Provincial Popular"), .vote .judicialCouncil
      [overHalfOfCast] [allOfThem]], .forCause [.consultation (.other
      "Comisión de Cuadros del Tribunal Provincial Popular"), .vote (.other
      "Consejo de Gobierno del Tribunal Provincial Popular") [overHalfOfCast] [allOfThem],
      .initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote
      .judicialCouncil [overHalfOfCast] [allOfThem]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote .judicialCouncil [overHalfOfCast]
      [allOfThem]], .forCause [.consultation (.other "Presidente del Tribunal Supremo Popular"),
      .consultation (.other "Presidente del Tribunal Provincial Popular"), .consultation (.other
      "organización sindical"), .vote .judicialCouncil [overHalfOfCast] [allOfThem]]]) ∧
    (cell.fire firstOfRules municipalPresident).2.value?.map (·.appoint.value?) =
      (cell.standard firstOfRules).2.value?.map (·.appoint.value?) ∧
    (cell.fire firstOfRules municipalPresidentDirect).1 = "without-competition" ∧
    (cell.fire firstOfRules municipalPresidentDirect).2.value?.map (·.remove.value?) =
      (cell.fire firstOfRules municipalPresident).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfRules provincialHead).2.value?.map (·.remove.value?) =
      (cell.fire firstOfRules municipalPresident).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfRules islandHead).2.value?.map (·.remove.value?) =
      (cell.fire firstOfRules municipalPresident).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfRules chamberPresident).1 = "supreme-judge" ∧
    (cell.fire firstOfRules chamberPresident).2.value?.map (·.remove.value?) = some (some
      magistrateDirectorRemovals) ∧
    (cell.fire firstOfRules supremeVice).2.value?.map (·.remove.value?) = some (some
      magistrateDirectorRemovals) ∧
    (cell.fire lastBeforeRules municipalPresident).1 = "professional-judge" := by
  and_intros <;> rfl

/-- From 19 January 2022 a revocation begun before that year goes on under the Ley No. 82, before
the body that elected the judge. Who acts for a provincial assembly is left to a person. -/
theorem a_revocation_begun_earlier_goes_on_under_the_law_of_1997 :
    (cell.fire firstOfRules municipalEarlier).1 = "earlier-revocation" ∧
    (cell.fire firstOfRules municipalEarlier).2.value?.map (·.remove) = some (.undetermined
      [assemblyGone]) ∧
    (cell.fire firstOfRules provincialEarlier).2.value?.map (·.remove) = some (.undetermined
      [assemblyGone]) ∧
    (cell.fire firstOfRules municipalDirectEarlier).2.value?.map (·.remove) = some (.undetermined
      [assemblyGone]) ∧
    (cell.fire firstOfRules provincialHeadEarlier).2.value?.map (·.remove) = some (.undetermined
      [assemblyGone]) ∧
    (cell.fire firstOfRules municipalOfCouncil).1 = "earlier-revocation" ∧
    (cell.fire firstOfRules municipalOfCouncil).2.value?.map (·.remove.value?) = some (some
      [.forCause [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote (.other
      "Consejo Provincial") [overHalfOfAll]], .forCause [.initiative [.actor (.other
      "Presidente del Tribunal Supremo Popular")], .vote (.other "Consejo Provincial")
      [overHalfOfAll]]]) ∧
    (cell.fire firstOfRules municipalDirectOfCouncil).2.value?.map (·.remove.value?) =
      (cell.fire firstOfRules municipalOfCouncil).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfRules provincialHeadOfCouncil).2.value?.map (·.remove.value?) =
      (cell.fire firstOfRules municipalOfCouncil).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfRules islandEarlier).2.value?.map (·.remove.value?) =
      (cell.fire lastOf82 islandEarlier).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfRules islandDirectEarlier).2.value?.map (·.remove.value?) =
      (cell.fire lastOf82 islandEarlier).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfRules islandHeadEarlier).2.value?.map (·.remove.value?) =
      (cell.fire lastOf82 islandHeadEarlier).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfRules supremeEarlier).2.value?.map (·.remove.value?) =
      (cell.fire lastOf82 supremeEarlier).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfRules supremeViceEarlier).2.value?.map (·.remove.value?) =
      (cell.fire lastOf82 supremeViceEarlier).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfRules supremePresidentEarlier).1 = "supreme-president" ∧
    (cell.fire firstOfRules supremePresidentEarlier).2.value?.map (·.remove.value?) =
      (cell.fire lastOf82 supremePresidentEarlier).2.value?.map (·.remove.value?) := by
  and_intros <;> rfl

/-- From 19 January 2022 the council may count the final exercise of a graduate linked to the courts
as the competition, and its vote stands in the place of the examination. The day before it may not.
      -/
theorem a_graduate_whose_exercise_counts :
    (cell.fire firstOfRules graduate).1 = "equated-exercise" ∧
    (cell.fire firstOfRules graduate).2.value?.map (·.nominate.value?) = some (some .application) ∧
    (cell.fire firstOfRules graduate).2.value?.map (·.appoint.value?) = some (some [approved,
      .consultation (.other "Comisión de Cuadros del Tribunal Provincial Popular"), .initiative
      [.actor (.other "Consejo de Gobierno del Tribunal Provincial Popular")], .elect
      .judicialCouncil]) ∧
    (cell.fire firstOfRules graduate).2.value?.map (·.remove.value?) =
      (cell.standard firstOfRules).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfRules graduatePresident).1 = "equated-exercise" ∧
    (cell.fire firstOfRules graduatePresident).2.value?.map (·.remove.value?) =
      (cell.fire firstOfRules municipalPresident).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfRules graduateEarlier).2.value?.map (·.remove) = some (.undetermined
      [assemblyGone]) ∧
    (cell.fire firstOfRules graduateOfCouncil).2.value?.map (·.remove.value?) =
      (cell.fire firstOfRules municipalOfCouncil).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfMilitaryLaw graduate).1 = "equated-exercise" ∧
    (cell.fire day2026 graduate).1 = "equated-exercise" ∧
    (cell.fire lastBeforeRules graduate).1 = "professional-judge" := by
  and_intros <;> rfl

/-- From 1 February 2022 the Minister of the armed forces is heard before the vice-president who
heads the military courts is proposed. The day before that office has the rule of the others. -/
theorem how_the_military_vice_president_is_chosen :
    (cell.fire lastBeforeMilitaryLaw militaryVice).1 = "supreme-vice-president" ∧
    (cell.fire lastBeforeMilitaryLaw militaryVice).2.value?.map (·.appoint.value?) =
      (cell.fire lastBeforeMilitaryLaw supremeVice).2.value?.map (·.appoint.value?) ∧
    (cell.fire firstOf82 militaryVice).1 = "supreme-vice-president" ∧
    (cell.fire firstOfMilitaryLaw militaryVice).1 = "military-vice-president" ∧
    (cell.fire firstOfMilitaryLaw militaryVice).2.value?.map (·.nominate.value?) = some (some (.only
      [.actor (.other "Presidente del Tribunal Supremo Popular")])) ∧
    (cell.fire firstOfMilitaryLaw militaryVice).2.value?.map (·.appoint.value?) = some (some
      [approved, .consultation (.other "Comisión de Cuadros del Tribunal Supremo Popular"),
      .consultation .minister, .elect
      .legislature]) ∧
    (cell.fire firstOfMilitaryRules militaryVice).1 = "military-vice-president" ∧
    (cell.fire firstOfMilitaryRules militaryVice).2.value?.map (·.appoint.value?) =
      (cell.fire firstOfMilitaryLaw militaryVice).2.value?.map (·.appoint.value?) ∧
    (cell.fire firstOfMilitaryRules militaryVice).2.value?.map (·.term.value?) =
      (cell.fire firstOfMilitaryRules supremeVice).2.value?.map (·.term.value?) ∧
    (cell.fire day2026 militaryViceRecess).2.value?.map (·.appoint.value?) = some (some
      [approved, .consultation (.other "Comisión de Cuadros del Tribunal Supremo Popular"),
      .consultation .minister, .elect (.other
      "Consejo de Estado")]) ∧
    (cell.fire day2026 militaryViceRecess).2.value?.map (·.confirm) = some ratified2020 ∧
    (cell.fire firstOfMilitaryLaw supremeVice).1 = "supreme-vice-president" ∧
    (cell.fire firstOfMilitaryLaw supremeVice).2.value?.map (·.appoint.value?) =
      (cell.fire firstOfRules supremeVice).2.value?.map (·.appoint.value?) ∧
    (cell.fire day2026 militaryViceExceptional).1 = "exceptional-situation" := by
  and_intros <;> rfl

/-- From 27 December 2000 to 8 May 2003 the part of the Minister of the armed forces in the election
of the vice-president who heads the military courts is left to a person. The president of the
Consejo de Estado proposes that vice-president, and the term and the removal are those of the
others. -/
theorem the_military_vice_president_under_the_decree_law_of_2000 :
    (cell.fire lastBefore215 militaryVice).1 = "supreme-vice-president" ∧
    (cell.fire lastBefore215 militaryVice).2 = (cell.fire lastBefore215 supremeVice).2 ∧
    (cell.fire firstOf215 militaryVice).1 = "military-vice-president" ∧
    (cell.fire firstOf215 militaryVice).2.value?.map (·.nominate.value?) = some (some (.only
      [.actor .headOfState])) ∧
    (cell.fire firstOf215 militaryVice).2.value?.map (·.appoint) = some (.undetermined
      [militaryViceElection]) ∧
    (cell.fire firstOf215 militaryVice).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire firstOf215 militaryVice).2.value?.map (·.term.value?) = some (some {}) ∧
    (cell.fire firstOf215 militaryVice).2.value?.map (·.remove) = some (.undetermined
      [councilRevokes]) ∧
    (cell.fire firstOf215 militaryViceRecess).2.value?.map (·.appoint) = some (.undetermined
      [militaryViceElection, councilElects]) ∧
    (cell.fire firstOf215 militaryViceRecess).2.value?.map (·.confirm) = some (.undetermined
      [councilReports]) ∧
    (cell.fire lastOf215 militaryVice).1 = "military-vice-president" ∧
    (cell.fire lastOf215 militaryVice).2 = (cell.fire firstOf215 militaryVice).2 ∧
    (cell.fire lastOf215 militaryViceExceptional).1 = "exceptional-situation" ∧
    (cell.fire firstOf97 militaryVice).1 = "supreme-vice-president" ∧
    (cell.fire firstOf97 militaryVice).2 = (cell.fire firstOf97 supremeVice).2 := by
  and_intros <;> rfl

/-- That decree-law and the Ley No. 97 change no other answer: on their days each other judge has
the answer of 9 April 2019. -/
theorem the_other_judges_from_2000_to_2019 :
    (cell.standard lastBefore215).1 = "municipal-judge" ∧
    (cell.standard lastBefore215).2 = (cell.standard lastOf82Alone).2 ∧
    (cell.fire lastBefore215 municipalDirect).1 = "without-competition" ∧
    (cell.fire lastBefore215 municipalDirect).2 = (cell.fire lastOf82Alone municipalDirect).2 ∧
    (cell.fire lastBefore215 provincial).1 = "provincial-judge" ∧
    (cell.fire lastBefore215 provincial).2 = (cell.fire lastOf82Alone provincial).2 ∧
    (cell.fire lastBefore215 provincialHead).1 = "provincial-head" ∧
    (cell.fire lastBefore215 provincialHead).2 = (cell.fire lastOf82Alone provincialHead).2 ∧
    (cell.fire lastBefore215 island).1 = "island-judge" ∧
    (cell.fire lastBefore215 island).2 = (cell.fire lastOf82Alone island).2 ∧
    (cell.fire lastBefore215 supreme).1 = "supreme-judge" ∧
    (cell.fire lastBefore215 supreme).2 = (cell.fire lastOf82Alone supreme).2 ∧
    (cell.fire lastBefore215 supremeVice).1 = "supreme-vice-president" ∧
    (cell.fire lastBefore215 supremeVice).2 = (cell.fire lastOf82Alone supremeVice).2 ∧
    (cell.fire lastBefore215 supremePresident).1 = "supreme-president" ∧
    (cell.fire lastBefore215 supremePresident).2 = (cell.fire lastOf82Alone supremePresident).2 ∧
    (cell.fire lastBefore215 municipalExceptional).1 = "exceptional-situation" ∧
    (cell.fire lastBefore215 municipalExceptional).2 =
      (cell.fire lastOf82Alone municipalExceptional).2 ∧
    (cell.standard firstOf215).1 = "municipal-judge" ∧
    (cell.standard firstOf215).2 = (cell.standard lastOf82Alone).2 ∧
    (cell.fire firstOf215 municipalDirect).1 = "without-competition" ∧
    (cell.fire firstOf215 municipalDirect).2 = (cell.fire lastOf82Alone municipalDirect).2 ∧
    (cell.fire firstOf215 provincial).1 = "provincial-judge" ∧
    (cell.fire firstOf215 provincial).2 = (cell.fire lastOf82Alone provincial).2 ∧
    (cell.fire firstOf215 provincialHead).1 = "provincial-head" ∧
    (cell.fire firstOf215 provincialHead).2 = (cell.fire lastOf82Alone provincialHead).2 ∧
    (cell.fire firstOf215 island).1 = "island-judge" ∧
    (cell.fire firstOf215 island).2 = (cell.fire lastOf82Alone island).2 ∧
    (cell.fire firstOf215 supreme).1 = "supreme-judge" ∧
    (cell.fire firstOf215 supreme).2 = (cell.fire lastOf82Alone supreme).2 ∧
    (cell.fire firstOf215 supremeVice).1 = "supreme-vice-president" ∧
    (cell.fire firstOf215 supremeVice).2 = (cell.fire lastOf82Alone supremeVice).2 ∧
    (cell.fire firstOf215 supremePresident).1 = "supreme-president" ∧
    (cell.fire firstOf215 supremePresident).2 = (cell.fire lastOf82Alone supremePresident).2 ∧
    (cell.fire firstOf215 municipalExceptional).1 = "exceptional-situation" ∧
    (cell.fire firstOf215 municipalExceptional).2 =
      (cell.fire lastOf82Alone municipalExceptional).2 ∧
    (cell.standard lastOf215).1 = "municipal-judge" ∧
    (cell.standard lastOf215).2 = (cell.standard lastOf82Alone).2 ∧
    (cell.fire lastOf215 municipalDirect).1 = "without-competition" ∧
    (cell.fire lastOf215 municipalDirect).2 = (cell.fire lastOf82Alone municipalDirect).2 ∧
    (cell.fire lastOf215 provincial).1 = "provincial-judge" ∧
    (cell.fire lastOf215 provincial).2 = (cell.fire lastOf82Alone provincial).2 ∧
    (cell.fire lastOf215 provincialHead).1 = "provincial-head" ∧
    (cell.fire lastOf215 provincialHead).2 = (cell.fire lastOf82Alone provincialHead).2 ∧
    (cell.fire lastOf215 island).1 = "island-judge" ∧
    (cell.fire lastOf215 island).2 = (cell.fire lastOf82Alone island).2 ∧
    (cell.fire lastOf215 supreme).1 = "supreme-judge" ∧
    (cell.fire lastOf215 supreme).2 = (cell.fire lastOf82Alone supreme).2 ∧
    (cell.fire lastOf215 supremeVice).1 = "supreme-vice-president" ∧
    (cell.fire lastOf215 supremeVice).2 = (cell.fire lastOf82Alone supremeVice).2 ∧
    (cell.fire lastOf215 supremePresident).1 = "supreme-president" ∧
    (cell.fire lastOf215 supremePresident).2 = (cell.fire lastOf82Alone supremePresident).2 ∧
    (cell.fire lastOf215 municipalExceptional).1 = "exceptional-situation" ∧
    (cell.fire lastOf215 municipalExceptional).2 =
      (cell.fire lastOf82Alone municipalExceptional).2 ∧
    (cell.standard firstOf97).1 = "municipal-judge" ∧
    (cell.standard firstOf97).2 = (cell.standard lastOf82Alone).2 ∧
    (cell.fire firstOf97 municipalDirect).1 = "without-competition" ∧
    (cell.fire firstOf97 municipalDirect).2 = (cell.fire lastOf82Alone municipalDirect).2 ∧
    (cell.fire firstOf97 provincial).1 = "provincial-judge" ∧
    (cell.fire firstOf97 provincial).2 = (cell.fire lastOf82Alone provincial).2 ∧
    (cell.fire firstOf97 provincialHead).1 = "provincial-head" ∧
    (cell.fire firstOf97 provincialHead).2 = (cell.fire lastOf82Alone provincialHead).2 ∧
    (cell.fire firstOf97 island).1 = "island-judge" ∧
    (cell.fire firstOf97 island).2 = (cell.fire lastOf82Alone island).2 ∧
    (cell.fire firstOf97 supreme).1 = "supreme-judge" ∧
    (cell.fire firstOf97 supreme).2 = (cell.fire lastOf82Alone supreme).2 ∧
    (cell.fire firstOf97 supremeVice).1 = "supreme-vice-president" ∧
    (cell.fire firstOf97 supremeVice).2 = (cell.fire lastOf82Alone supremeVice).2 ∧
    (cell.fire firstOf97 supremePresident).1 = "supreme-president" ∧
    (cell.fire firstOf97 supremePresident).2 = (cell.fire lastOf82Alone supremePresident).2 ∧
    (cell.fire firstOf97 municipalExceptional).1 = "exceptional-situation" ∧
    (cell.fire firstOf97 municipalExceptional).2 =
      (cell.fire lastOf82Alone municipalExceptional).2 := by
  and_intros <;> rfl

/-- The part of the ministry in the removal of that vice-president is left to a person until 12
June 2022. From the next day whether a loss of capacity is still a ground to revoke is left to a
person. -/
theorem how_the_military_vice_president_is_removed :
    (cell.fire lastBeforeMilitaryLaw militaryVice).2.value?.map (·.remove.value?) =
      (cell.fire lastBeforeMilitaryLaw supremeVice).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfMilitaryLaw militaryVice).2.value?.map (·.remove) = some (.undetermined
      [coordination]) ∧
    (cell.fire lastBeforeMilitaryRules militaryVice).2.value?.map (·.remove) = some (.undetermined
      [coordination]) ∧
    (cell.fire firstOfMilitaryRules militaryVice).2.value?.map (·.remove) = some (.undetermined
      [capacity]) ∧
    (cell.fire day2026 militaryViceRecess).2.value?.map (·.remove) = some (.undetermined
      [capacity]) ∧
    (cell.fire firstOfMilitaryLaw supremeVice).2.value?.map (·.remove.value?) =
      (cell.fire firstOfRules supremeVice).2.value?.map (·.remove.value?) := by
  and_intros <;> rfl

/-- A removal of that vice-president begun before 2022 goes on under the Ley No. 82. Which law
governs one begun in January 2022 is left to a person. -/
theorem an_earlier_removal_of_the_military_vice_president :
    (cell.fire firstOfMilitaryLaw militaryViceEarlier).2.value?.map (·.remove.value?) =
      (cell.fire firstOfRules supremeViceEarlier).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfMilitaryRules militaryViceEarlier).2.value?.map (·.remove.value?) =
      (cell.fire firstOfRules supremeViceEarlier).2.value?.map (·.remove.value?) ∧
    (cell.fire lastBeforeMilitaryLaw militaryViceJanuary).2.value?.map (·.remove.value?) =
      (cell.fire lastBeforeMilitaryLaw militaryVice).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOfMilitaryLaw militaryViceJanuary).2.value?.map (·.remove) = some
      (.undetermined [januaryRevocation, coordination]) ∧
    (cell.fire firstOfMilitaryRules militaryViceJanuary).2.value?.map (·.remove) = some
      (.undetermined [januaryRevocation, capacity]) := by
  and_intros <;> rfl

/-- That fact changes nothing else: how the judge is chosen and serves, the days before 2022, and an
exceptional situation. -/
theorem what_an_earlier_revocation_leaves_as_it_was :
    (cell.fire firstOf140 municipalEarlier).2.value?.map (·.nominate.value?) = some (some
      (.application)) ∧
    (cell.fire firstOf140 municipalEarlier).2.value?.map (·.appoint.value?) =
      (cell.standard firstOf140).2.value?.map (·.appoint.value?) ∧
    (cell.fire firstOf140 municipalEarlier).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire firstOf140 municipalEarlier).2.value?.map (·.term.value?) = some (some {}) ∧
    (cell.fire lastOf82 municipalEarlier).1 = "municipal-judge" ∧
    (cell.fire lastOf82 municipalEarlier).2.value?.map (·.remove.value?) =
      (cell.standard lastOf82).2.value?.map (·.remove.value?) ∧
    (cell.fire firstOf140 municipalExceptionalEarlier).1 = "exceptional-situation" ∧
    (cell.fire firstOfRules municipalExceptionalEarlier).1 = "exceptional-situation" := by
  and_intros <;> rfl

/-- From 10 April 2019 the Assembly ratifies, by a vote, the judges of the Supreme Court whom the
Consejo de Estado elects between sessions. The majority is that of the votes cast, and from 16
January 2020 that of the valid votes. -/
theorem the_assembly_ratifies_what_the_council_elects :
    ratified2019.value? = some [.vote .legislature [overHalfOfCast] [overHalfOfAll]] ∧
    ratified2020.value? = some [.vote .legislature [overHalfOfValid] [overHalfOfAll]] ∧
    (cell.fire firstOfConstitution supremeRecess).2.value?.map (·.confirm) = some ratified2019 ∧
    (cell.fire firstOfConstitution supremeViceRecess).2.value?.map (·.confirm) = some ratified2019 ∧
    (cell.fire firstOf127 supremeRecess).2.value?.map (·.confirm) = some ratified2019 ∧
    (cell.fire firstOf127 supremeViceRecess).2.value?.map (·.confirm) = some ratified2019 ∧
    (cell.fire firstOf131 supremeRecess).2.value?.map (·.confirm) = some ratified2020 ∧
    (cell.fire firstOf131 supremeViceRecess).2.value?.map (·.confirm) = some ratified2020 ∧
    (cell.fire firstOfAgreement supremeRecess).2.value?.map (·.confirm) = some ratified2020 ∧
    (cell.fire firstOfAgreement supremeViceRecess).2.value?.map (·.confirm) = some ratified2020 ∧
    (cell.fire day2026 supremeRecess).2.value?.map (·.confirm) = some ratified2020 ∧
    (cell.fire day2026 supremeViceRecess).2.value?.map (·.confirm) = some ratified2020 := by
  and_intros <;> rfl

/-- Until 9 April 2019, whether the Assembly had to approve an election by the Consejo de Estado is
left to a person, for each post. -/
theorem approval_afterwards_is_left_to_a_person_until_2019 :
    (cell.fire firstOf82 supremeRecess).2.value?.map (·.confirm) = some (.undetermined
      [councilReports]) ∧
    (cell.fire firstOf82 supremeDirectRecess).2.value?.map (·.confirm) = some (.undetermined
      [councilReports]) ∧
    (cell.fire firstOf82 supremeViceRecess).2.value?.map (·.confirm) = some (.undetermined
      [councilReports]) ∧
    (cell.fire firstOf82 supremePresidentRecess).2.value?.map (·.confirm) = some (.undetermined
      [councilReports]) ∧
    (cell.fire firstOfRegulation supremeRecess).2.value?.map (·.confirm) = some (.undetermined
      [councilReports]) ∧
    (cell.fire firstOfRegulation supremeDirectRecess).2.value?.map (·.confirm) = some (.undetermined
      [councilReports]) ∧
    (cell.fire firstOfRegulation supremeViceRecess).2.value?.map (·.confirm) = some (.undetermined
      [councilReports]) ∧
    (cell.fire firstOfRegulation supremePresidentRecess).2.value?.map (·.confirm) = some
      (.undetermined [councilReports]) ∧
    (cell.fire lastOf82Alone supremeRecess).2.value?.map (·.confirm) = some (.undetermined
      [councilReports]) ∧
    (cell.fire lastOf82Alone supremeDirectRecess).2.value?.map (·.confirm) = some (.undetermined
      [councilReports]) ∧
    (cell.fire lastOf82Alone supremeViceRecess).2.value?.map (·.confirm) = some (.undetermined
      [councilReports]) ∧
    (cell.fire lastOf82Alone supremePresidentRecess).2.value?.map (·.confirm) = some (.undetermined
      [councilReports]):= by
  and_intros <;> rfl

/-- Where the Assembly elects no other body confirms: the judges and the vice-presidents while it
sits, and the court's President, from 10 April 2019 on any day. -/
theorem no_ratification_where_the_assembly_elects :
    (cell.fire firstOf82 supreme).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire firstOf82 supremeVice).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire firstOf82 supremePresident).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire lastOf82Alone supreme).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire lastOf82Alone supremeVice).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire lastOf82Alone supremePresident).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire firstOfConstitution supremePresidentRecess).2.value?.map (·.confirm.value?) = some
      (some []) ∧
    (cell.fire firstOfConstitution supreme).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire firstOf127 supremeVice).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire firstOf131 supreme).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire lastOf82 supremeVice).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire day2026 supreme).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire day2026 supremeVice).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.fire day2026 supremePresidentRecess).2.value?.map (·.confirm.value?) = some (some
      []) := by
  and_intros <;> rfl

/-- Until 9 April 2019 the Constitution of 1976 says how the Provincial Assembly votes. From the
next day to 7 February 2020 the Reglamento of the provincial assemblies of 1995 does, with the same
majority. -/
theorem how_the_provincial_assembly_decides :
    (cell.standard lastOf82Alone).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote (.other
      "Asamblea Provincial del Poder Popular") [overHalfOfCast] [overHalfOfAll]], .forCause
      [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote (.other
      "Asamblea Provincial del Poder Popular") [overHalfOfCast] [overHalfOfAll]]]) ∧
    (cell.fire lastOf82Alone municipalDirect).2.value?.map (·.remove.value?) =
      (cell.standard lastOf82Alone).2.value?.map (·.remove.value?) ∧
    (cell.fire lastOf82Alone provincial).2.value?.map (·.remove.value?) =
      (cell.standard lastOf82Alone).2.value?.map (·.remove.value?) ∧
    (cell.fire lastOf82Alone provincialHead).2.value?.map (·.remove.value?) =
      (cell.standard lastOf82Alone).2.value?.map (·.remove.value?) ∧
    (cell.standard firstOfConstitution).2.value?.map (·.remove.value?) = some (some [.forCause
      [.consultation (.other "Presidente del Tribunal Supremo Popular"), .vote (.other
      "Asamblea Provincial del Poder Popular") [overHalfOfCast] [overHalfOfAll]], .forCause
      [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")], .vote (.other
      "Asamblea Provincial del Poder Popular") [overHalfOfCast] [overHalfOfAll]]]) := by
  and_intros <;> rfl

/-- During an exceptional situation who proposes, elects and removes judges is left to a person,
with a gap; the tenure stays. -/
theorem an_exceptional_situation :
    (cell.fire firstOf82 municipalExceptional).1 = "exceptional-situation" ∧
    (cell.fire firstOf82 municipalExceptional).2.value?.map (·.appoint) = some (.undetermined
      [situation, specialRules]) ∧
    (cell.fire firstOf82 municipalExceptional).2.value?.map (·.term.value?) = some (some {}) ∧
    (cell.fire firstOfConstitution municipalExceptional).1 = "exceptional-situation" ∧
    (cell.fire firstOfConstitution municipalExceptional).2.value?.map (·.appoint) = some
      (.undetermined [situation2019, specialRules2019]) ∧
    (cell.fire firstOfConstitution municipalExceptional).2.value?.map (·.term.value?) = some (some
      {}) ∧
    (cell.fire firstOf127 municipalExceptional).1 = "exceptional-situation" ∧
    (cell.fire firstOf127 municipalExceptional).2.value?.map (·.remove) = some (.undetermined
      [situation2019, specialRules2019]) ∧
    (cell.fire firstOf127 municipalExceptional).2.value?.map (·.term.value?) = some (some {}) ∧
    (cell.fire firstOf131 municipalExceptional).1 = "exceptional-situation" ∧
    (cell.fire firstOfGovernors municipalExceptional).1 = "exceptional-situation" ∧
    (cell.fire firstOf131 municipalExceptional).2.value?.map (·.nominate) = some (.undetermined
      [situation2020, specialRules2019]) ∧
    (cell.fire firstOf131 municipalExceptional).2.value?.map (·.term.value?) = some (some {}) ∧
    (cell.fire firstOfAgreement municipalExceptional).1 = "exceptional-situation" ∧
    (cell.fire firstOfAgreement municipalExceptional).2.value?.map (·.appoint) = some
      (.undetermined [situation2020, specialRules2019]) ∧
    (cell.fire firstOfAgreement municipalExceptional).2.value?.map (·.term.value?) = some (some
      {}) ∧
    (cell.fire firstOf140 municipalExceptional).1 = "exceptional-situation" ∧
    (cell.fire firstOf140 municipalExceptional).2.value?.map (·.nominate) = some (.undetermined
      [situation2022, specialRules2019]) ∧
    (cell.fire firstOf140 municipalExceptional).2.value?.map (·.appoint) = some (.undetermined
      [situation2022, specialRules2019]) ∧
    (cell.fire firstOf140 municipalExceptional).2.value?.map (·.confirm) = some (.undetermined
      [situation2022, specialRules2019]) ∧
    (cell.fire firstOf140 municipalExceptional).2.value?.map (·.remove) = some (.undetermined
      [situation2022, specialRules2019]) ∧
    (cell.fire firstOf140 municipalExceptional).2.value?.map (·.term.value?) = some (some {}) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovJudiciaryJudgeSelection
