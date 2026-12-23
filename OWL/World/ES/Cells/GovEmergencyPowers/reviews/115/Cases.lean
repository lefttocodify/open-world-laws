import OWL.World.ES.Cells.GovEmergencyPowers.Encoding

/-!
# Spain's emergency powers: the cases of review 115

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
articles 17 to 21, 28, 37, 55, 78, 79 and 116, the Organic Law 4/1981, articles 13 to 15, the
Standing Orders of the Congress of 1982, articles 57, 58, 78, 79, 90, 163 and 165, and the
Government Act of 1997, article 5, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovEmergencyPowers

open OWL OWL.Topics.Gov.EmergencyPowers.V1

/-- The day before the Constitution was published, 28 December 1978. -/
def r115eve : Date := { year := 1978, month := 12, day := 28 }

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r115first : Date := { year := 1978, month := 12, day := 29 }

/-- The day from which the mirror holds the Organic Law 4/1981, 6 June 1981. -/
def r115law : Date := { year := 1981, month := 6, day := 6 }

/-- The day the Standing Orders of the Congress came into force, 24 February 1982. -/
def r115orders : Date := { year := 1982, month := 2, day := 24 }

/-- The day from which the mirror holds the Government Act, 18 December 1997. -/
def r115act : Date := { year := 1997, month := 12, day := 18 }

/-- The day from which the mirror holds the second wording of article 163 of the Standing Orders
of the Congress, 31 July 2025. -/
def r115reworded : Date := { year := 2025, month := 7, day := 31 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r115late : Date := { year := 2026, month := 12, day := 1 }

/-- Article 116.3 of the Constitution: «su duración, que no podrá exceder de treinta días»,
days the text does not qualify. -/
def r115thirty : Duration := { count := 30, unit := .unqualifiedDay }

/-- The same thirty days and «otro plazo igual», one more term of the same length. -/
def r115sixty : Duration := { count := 60, unit := .unqualifiedDay }

/-- Article 79.2 of the Constitution: «aprobados por la mayoría de los miembros presentes». -/
def r115present : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }

/-- Article 79.1 of the Constitution: «con asistencia de la mayoría de sus miembros». -/
def r115quorum : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- The Government's request for the Congress's authorisation. -/
def r115ask : Step := .initiative [.actor .cabinet]

/-- The vote of the Congreso de los Diputados on the request, by its ordinary majority. -/
def r115vote : Step := .vote .lowerChamber [r115present] [r115quorum]

/-- The two steps of article 116.3 of the Constitution, «previa autorización del Congreso de los
Diputados»: the request, then the vote. The decree that follows is not a step. -/
def r115steps : List Step := [r115ask, r115vote]

/-- Core's nearest rights for the articles that article 55.1 of the Constitution lists: 17 as
liberty, 18.2 as the home, 18.3 as privacy, 19 as movement, 20.1 a) and d) and 20.5 as
expression, 21 as assembly, and 28.2 and 37.2 as strike. -/
def r115seven : Among Right :=
  .only [.liberty, .home, .privacy, .movement, .expression, .assembly, .strike]

/-- The same seven, with the habeas corpus of article 17.4 as a right of its own. -/
def r115eight : Among Right :=
  .only [.liberty, .habeasCorpus, .home, .privacy, .movement, .expression, .assembly, .strike]

/-- The seven, with the guarantees of the detained of article 17.3, which article 55.1 keeps
from the state of exception. -/
def r115siege : Among Right :=
  .only [.liberty, .fairTrial, .home, .privacy, .movement, .expression, .assembly, .strike]

/-- The eight, with the same guarantees of the detained. -/
def r115nine : Among Right :=
  .only
    [.liberty, .habeasCorpus, .fairTrial, .home, .privacy, .movement, .expression, .assembly,
      .strike]

/-- Article 116.3 of the Constitution, «será declarado por el Gobierno mediante decreto acordado
en Consejo de Ministros, previa autorización del Congreso de los Diputados»: in 2026 the
Government asks and the Congress votes by its ordinary majority, and nothing else is a step. -/
theorem government_asks_and_the_congress_authorises :
    (cell.standard r115late).2.value?.map (·.declare.value?.map (fun s => Same.same s r115steps))
      = some (some true) := by
  and_intros <;> rfl

/-- Articles 116.3 and 79 of the Constitution were in force on its first day: the same two steps
declare the state of exception from then, before the organic law of article 116.1 existed. -/
theorem constitution_alone_gives_the_two_steps_on_its_first_day :
    (cell.standard r115first).2.value?.map
      (·.declare.value?.map (fun s => Same.same s r115steps))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 13 of the Organic Law 4/1981, «el Gobierno remitirá al Congreso de los Diputados una
solicitud de autorización», sets no majority of its own: on the day the mirror holds the law
from, the two steps are those of the Constitution. -/
theorem organic_law_keeps_the_two_steps :
    (cell.standard r115law).2.value?.map (·.declare.value?.map (fun s => Same.same s r115steps))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 163.1 of the Standing Orders of the Congress, «necesitará la previa autorización del
Congreso de los Diputados», and its article 79.1, «la mayoría simple de los miembros presentes
del órgano correspondiente», which is read the same: on the Standing Orders' first day the two
steps are those of the Constitution. -/
theorem standing_orders_keep_the_two_steps :
    (cell.standard r115orders).2.value?.map
      (·.declare.value?.map (fun s => Same.same s r115steps))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 5.1 f) of the Government Act gives the declaration to the Consejo de Ministros,
«Declarar los estados de alarma y de excepción», which is the same actor: on the Act's first day
the two steps are unchanged. -/
theorem government_act_names_the_same_government :
    (cell.standard r115act).2.value?.map (·.declare.value?.map (fun s => Same.same s r115steps))
      = some (some true) := by
  and_intros <;> rfl

/-- The second wording of article 163.1 of the Standing Orders, «necesitará la previa
autorización del Congreso», changes no step: on its first day the two steps are unchanged. -/
theorem second_wording_of_the_standing_orders_changes_no_step :
    (cell.standard r115reworded).2.value?.map
      (·.declare.value?.map (fun s => Same.same s r115steps))
      = some (some true) := by
  and_intros <;> rfl

/-- The majority of all members is the state of siege's, article 116.4 of the Constitution, «por
la mayoría absoluta del Congreso de los Diputados»: article 116.3 asks no such majority for the
state of exception, so no step of the declaration is a vote by more than half of all members. -/
theorem absolute_majority_of_the_siege_is_not_asked :
    (cell.standard r115late).2.value?.map
      (·.declare.value?.map (·.any (fun s => Same.same s (.vote .lowerChamber [r115quorum]))))
      = some (some false) := by
  and_intros <;> rfl

/-- Article 116.3 of the Constitution: «su duración, que no podrá exceder de treinta días». One
declaration lasts thirty days at most, days the text does not qualify. -/
theorem a_declaration_lasts_thirty_days_at_most :
    (cell.standard r115late).2.value?.map (·.lasts.value?) = some (some r115thirty) := by
  and_intros <;> rfl

/-- The same words were in force on the Constitution's first day. -/
theorem thirty_days_from_the_first_day :
    (cell.standard r115first).2.value?.map (·.lasts.value?) = some (some r115thirty) := by
  and_intros <;> rfl

/-- Article 163.2 of the Standing Orders of the Congress restates the thirty days, and its
article 90.1 counts the Standing Orders' own terms in working days. The term is the
Constitution's, which does not say how its days count: on the Standing Orders' first day it is
neither thirty calendar days nor a month. -/
theorem thirty_days_are_neither_calendar_days_nor_a_month :
    (cell.standard r115orders).2.value?.map
      (·.lasts.value?.map (fun d =>
        Same.same d { count := 30, unit := .day } || Same.same d { count := 1, unit := .month }))
      = some (some false) := by
  and_intros <;> rfl

/-- Article 116.3 of the Constitution: «prorrogables por otro plazo igual, con los mismos
requisitos». In 2026 the extension takes the Government's request and the Congress's vote. -/
theorem extension_takes_the_request_and_the_vote :
    (cell.standard r115late).2.value?.map (·.renew.value?.map (fun s => Same.same s r115steps))
      = some (some true) := by
  and_intros <;> rfl

/-- The same words were in force on the Constitution's first day. -/
theorem extension_from_the_first_day :
    (cell.standard r115first).2.value?.map (·.renew.value?.map (fun s => Same.same s r115steps))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 15.3 of the Organic Law 4/1981, «el Gobierno podrá solicitar del Congreso de los
Diputados la prórroga de aquél», and article 163.1 of the Standing Orders, «declarar el estado
de excepción o prorrogar el ya declarado»: on the Standing Orders' first day the extension is
made as the declaration is. -/
theorem extension_is_made_as_the_declaration_is :
    (cell.standard r115orders).2.value?.map (fun a => Same.same a.renew a.declare)
      = some true := by
  and_intros <;> rfl

/-- Article 116.3 of the Constitution: thirty days, «prorrogables por otro plazo igual». The
text gives one more term of the same length and no other, so a state of exception lasts sixty
days in all at most. -/
theorem state_of_exception_lasts_sixty_days_in_all :
    (cell.standard r115late).2.value?.map (·.longest.value?) = some (some (some r115sixty)) := by
  and_intros <;> rfl

/-- The same words were in force on the Constitution's first day. -/
theorem sixty_days_in_all_from_the_first_day :
    (cell.standard r115first).2.value?.map (·.longest.value?)
      = some (some (some r115sixty)) := by
  and_intros <;> rfl

/-- Article 55.1 of the Constitution: «Los derechos reconocidos en los artículos 17, 18,
apartados 2 y 3, artículos 19, 20, apartados 1, a) y d), y 5, artículos 21, 28, apartado 2, y
artículo 37, apartado 2, podrán ser suspendidos». Only the rights listed, as Core's nearest
rights, with or without the habeas corpus of article 17.4 as a right of its own. -/
theorem only_the_rights_of_article_55_may_be_suspended :
    (cell.standard r115late).2.value?.map
      (·.rights.value?.map (fun a => Same.same a r115seven || Same.same a r115eight))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 55.1 of the Constitution: «Se exceptúa de lo establecido anteriormente el apartado 3
del artículo 17 para el supuesto de declaración de estado de excepción». The guarantees of the
detained are not among the rights a state of exception may suspend. -/
theorem guarantees_of_the_detained_are_kept :
    (cell.standard r115late).2.value?.map
      (·.rights.value?.map (fun a => Same.same a r115siege || Same.same a r115nine))
      = some (some false) := by
  and_intros <;> rfl

/-- Article 55 of the Constitution has one wording in the mirror, and article 13.2 a) of the
Organic Law 4/1981 allows no other right, «que no podrán ser otros que los enumerados en el
apartado uno del artículo cincuenta y cinco de la Constitución»: the rights in 2026 are those of
the first day. -/
theorem rights_in_2026_are_those_of_the_first_day :
    (cell.standard r115late).2.value?.map (fun a =>
      (cell.standard r115first).2.value?.map (fun b => Same.same a.rights b.rights))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 116.5 of the Constitution passes to the Diputación Permanente «las competencias del
Congreso», which are not the Government's: once the Congress is dissolved, the Government still
asks first. -/
theorem government_still_asks_once_the_congress_is_dissolved :
    (cell.fire r115late { dissolved := true }).2.value?.map
      (·.declare.value?.map (·.any (fun s => Same.same s r115ask)))
      = some (some true) := by
  and_intros <;> rfl

/-- The same article 116.5, and articles 57 and 165.2 of the Standing Orders of the Congress,
«serán asumidas por su Diputación Permanente»: once the Congress is dissolved its standing
committee authorises in its place, so no step of the declaration is a vote of the Congress. -/
theorem congress_does_not_vote_once_dissolved :
    (cell.fire r115late { dissolved := true }).2.value?.map
      (·.declare.value?.map (·.any (fun s => Same.same s r115vote)))
      = some (some false) := by
  and_intros <;> rfl

/-- Article 116.3 of the Constitution gives the extension «con los mismos requisitos»: once the
Congress is dissolved the extension is not the one of the standard question either. -/
theorem dissolution_changes_who_extends :
    (cell.fire r115late { dissolved := true }).2.value?.map (fun a =>
      (cell.standard r115late).2.value?.map (fun b => Same.same a.renew b.renew))
      = some (some false) := by
  and_intros <;> rfl

/-- Article 116.5 of the Constitution was in force on its first day: the declaration with the
Congress dissolved is not the one of the standard question from then, whatever the answer says of
how the standing committee votes before the Standing Orders of 1982. -/
theorem dissolution_changes_who_authorises_from_the_first_day :
    (cell.fire r115first { dissolved := true }).2.value?.map (fun a =>
      (cell.standard r115first).2.value?.map (fun b => Same.same a.declare b.declare))
      = some (some false) := by
  and_intros <;> rfl

/-- Articles 55.1 and 116.3 of the Constitution do not turn on who authorises: once the Congress
is dissolved, how long a declaration lasts, how long the state lasts in all and which rights it
may suspend stay as they were. -/
theorem dissolution_changes_neither_the_lengths_nor_the_rights :
    (cell.fire r115late { dissolved := true }).2.value?.map (fun a =>
      (cell.standard r115late).2.value?.map (fun b =>
        Same.same a.lasts b.lasts && Same.same a.longest b.longest && Same.same a.rights b.rights))
      = some (some true) := by
  and_intros <;> rfl

/-- The day before the Constitution was published is outside the cell's coverage. -/
theorem eve_of_the_constitution_is_outside_coverage :
    (cell.standard r115eve).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovEmergencyPowers
