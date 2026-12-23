import OWL.World.ES.Cells.GovElectionsManagementBody.Encoding

/-!
# Spain's election management body: the cases of review 133

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
its article 70 and its eighth transitional provision, and the Organic Law 5/1985 on the general
electoral regime, articles 8, 9, 16, 17 and 108 and its repealing provision, as the text mirror
holds them.
-/

namespace OWL.World.ES.Cells.GovElectionsManagementBody

open OWL OWL.Topics.Gov.Elections.ManagementBody.V1

/-- The day before the Constitution was published, 28 December 1978. -/
def r133eve : Date := { year := 1978, month := 12, day := 28 }

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r133first : Date := { year := 1978, month := 12, day := 29 }

/-- The day before the mirror holds the Organic Law 5/1985 from, 20 June 1985. -/
def r133old : Date := { year := 1985, month := 6, day := 20 }

/-- The day from which the mirror holds the Organic Law 5/1985, 21 June 1985. -/
def r133law : Date := { year := 1985, month := 6, day := 21 }

/-- The day before the second wording of article 9 of the Organic Law, 14 March 1991. -/
def r133before : Date := { year := 1991, month := 3, day := 14 }

/-- The day of the second wording of article 9 of the Organic Law, 15 March 1991. -/
def r133second : Date := { year := 1991, month := 3, day := 15 }

/-- A day in 2026. -/
def r133late : Date := { year := 2026, month := 12, day := 1 }

/-- The law that the repealing provision of the Organic Law 5/1985 names first, «el Real
Decreto-ley 20/1977, de 18 de marzo, sobre normas electorales», which the mirror does not
hold. -/
def r133gap : Blocker := .gap "Real Decreto-ley 20/1977, de 18 de marzo, sobre normas electorales"

/-- Article 9.1 a) of the Organic Law 5/1985, the members drawn by lot. -/
def r133nine : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-9", version := "1985-06-21"
    language := "es"
    quote := "Ocho Vocales Magistrados del Tribunal Supremo, designados mediante insaculación \
      por el Consejo General del Poder Judicial." }

/-- Whether a route is that of the eight judges of article 9.1 a). -/
def r133judges : Route → Bool := fun r => r.seats.value? == some (.exactly 8)

/-- Whether a route is that of the five professors of article 9.1 b). -/
def r133professors : Route → Bool := fun r => r.seats.value? == some (.exactly 5)

/-- Whether, on a day, the answer has a route of one kind for which a statement holds. -/
def r133route : Date → (Route → Bool) → (Route → Bool) → Bool := fun d which p =>
  (cell.standard d).2.value?.map (fun a =>
    a.routes.value?.map (·.any (fun r => which r && p r))) == some (some true)

/-- Whether, on a day, a statement holds for every route of the answer. -/
def r133each : Date → (Route → Bool) → Bool := fun d p =>
  (cell.standard d).2.value?.map (fun a => a.routes.value?.map (·.all p)) == some (some true)

/-- Article 9.1 a): «designados mediante insaculación por el Consejo General del Poder
Judicial». -/
def r133lot : Step := .lot .judicialCouncil

/-- Article 9.3: «Los Vocales designados serán nombrados por Real Decreto», the King's act under
article 62 f) of the Constitution. -/
def r133king : Step := .decision .headOfState

/-- Whether a step is the ninety days of article 9.2, «en los noventa días siguientes a la
sesión constitutiva del Congreso de los Diputados», as a deadline, in days as the text counts
them or in the calendar days of article 119, whatever is written to follow its lapse. -/
def r133ninety : Step → Bool := fun s =>
  Same.same s (.deadline { count := 90, unit := .unqualifiedDay } .fails) ||
    Same.same s (.deadline { count := 90, unit := .unqualifiedDay } .proceeds) ||
    Same.same s (.deadline { count := 90, unit := .unqualifiedDay } .unstated) ||
    Same.same s (.deadline { count := 90, unit := .day } .fails) ||
    Same.same s (.deadline { count := 90, unit := .day } .proceeds) ||
    Same.same s (.deadline { count := 90, unit := .day } .unstated)

/-- Whether a step belongs to the Royal Decree or to the ninety days: the King's act, the
Council of Ministers' agreement of the decree that article 62 f) of the Constitution speaks of,
or the deadline. -/
def r133decree : Step → Bool := fun s =>
  Same.same s r133king || Same.same s (.decision .cabinet) || r133ninety s

/-- Article 16.2: «el acuerdo de la mayoría absoluta de sus componentes». -/
def r133half : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- The ways to remove a member that article 16 may be read to give: none, since the members
«son inamovibles» and the text speaks of a suspension, or one for a cause the law states, the
electoral offences, by the central board's own decision. -/
def r133ousts : List Removal → Bool := fun w =>
  Same.same w [] || Same.same w [.forCause [.vote .electionBody [r133half]]] ||
    Same.same w [.forCause [.decision .electionBody]]

/-- The Constitution was published on 29 December 1978; the day before is outside the cell. -/
theorem r133_eve_of_the_constitution_is_before_the_cell :
    (cell.standard r133eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The Constitution does not say who runs the elections, and its eighth transitional provision
keeps «las normas vigentes con anterioridad» for them. The decree-law of 1977 was that law, and
the mirror does not hold it: on the first day who runs the elections is a gap. -/
theorem r133_who_runs_the_elections_waits_for_the_decree_law_on_the_first_day :
    (Same.same (cell.standard r133first).2 (.undetermined [r133gap]) ||
      (cell.standard r133first).2.value?.map (fun a =>
        Same.same a.body (.undetermined [r133gap])) == some true) = true := by
  and_intros <;> rfl

/-- Nor does the Constitution say how the members of an electoral board are chosen: on the first
day the routes are a gap. -/
theorem r133_how_the_members_come_waits_for_the_decree_law_on_the_first_day :
    (Same.same (cell.standard r133first).2 (.undetermined [r133gap]) ||
      (cell.standard r133first).2.value?.map (fun a =>
        Same.outcomesBy Same.sets a.routes (.undetermined [r133gap])) == some true) = true := by
  and_intros <;> rfl

/-- The day before the Organic Law 5/1985, 20 June 1985, who runs the elections is still a
gap. -/
theorem r133_who_runs_the_elections_is_still_a_gap_on_20_june_1985 :
    (Same.same (cell.standard r133old).2 (.undetermined [r133gap]) ||
      (cell.standard r133old).2.value?.map (fun a =>
        Same.same a.body (.undetermined [r133gap])) == some true) = true := by
  and_intros <;> rfl

/-- The same day the routes are still a gap. -/
theorem r133_how_the_members_come_is_still_a_gap_on_20_june_1985 :
    (Same.same (cell.standard r133old).2 (.undetermined [r133gap]) ||
      (cell.standard r133old).2.value?.map (fun a =>
        Same.outcomesBy Same.sets a.routes (.undetermined [r133gap])) == some true) = true := by
  and_intros <;> rfl

/-- Article 8 of the Organic Law 5/1985: the electoral administration, the boards and the polling
stations, a body set up for the elections. From 21 June 1985 an election body runs them. -/
theorem r133_an_election_body_runs_the_elections_from_21_june_1985 :
    (cell.standard r133law).2.value?.map (·.body.value?) = some (some .electionBody) := by
  and_intros <;> rfl

/-- Article 9.1: the central board «está compuesta por» eight members and five. The routes are
two, of eight seats and of five, in either order. -/
theorem r133_eight_seats_and_five_from_21_june_1985 :
    (cell.standard r133law).2.value?.map (fun a => a.routes.value?.map (·.map (·.seats.value?))) =
        some (some [some (.exactly 8), some (.exactly 5)]) ∨
      (cell.standard r133law).2.value?.map (fun a =>
        a.routes.value?.map (·.map (·.seats.value?))) =
        some (some [some (.exactly 5), some (.exactly 8)]) := by
  decide +kernel

/-- Article 9.1 a): the eight judges are drawn by lot, so no one puts their names forward. -/
theorem r133_nobody_puts_forward_the_eight_judges :
    r133route r133law r133judges (fun r =>
      Same.same r.appointment.nominate (.notApplicable "drawn by lot" [r133nine])) = true := by
  and_intros <;> rfl

/-- Article 9.1 a): the General Council of the Judiciary holds the draw. -/
theorem r133_judicial_council_draws_the_eight_judges_by_lot :
    r133route r133law r133judges (fun r =>
      r.appointment.appoint.value?.map (·.any (fun s => Same.same s r133lot)) == some true) =
      true := by
  and_intros <;> rfl

/-- Article 9.3: the judges drawn are appointed by Royal Decree, the King's act. -/
theorem r133_royal_decree_appoints_the_eight_judges :
    r133route r133law r133judges (fun r =>
      r.appointment.appoint.value?.map (·.any (fun s => Same.same s r133king)) == some true) =
      true := by
  and_intros <;> rfl

/-- No one votes on the eight judges and no one elects them: every step is the draw, or belongs
to the decree or to the ninety days. -/
theorem r133_nothing_but_the_draw_and_the_decree_for_the_eight_judges :
    r133route r133law r133judges (fun r =>
      r.appointment.appoint.value?.map (·.all (fun s => Same.same s r133lot || r133decree s)) ==
        some true) = true := by
  and_intros <;> rfl

/-- Article 9.1 b): the five professors are designated «a propuesta conjunta de los partidos,
federaciones, coaliciones o agrupaciones de electores con representación en el Congreso de los
Diputados». Only they put the names forward. -/
theorem r133_parties_in_the_congress_put_forward_the_five_professors :
    r133route r133law r133professors (fun r =>
      r.appointment.nominate.value?.map (fun n => Same.same n (.only [.actor .parties])) ==
        some true) = true := by
  and_intros <;> rfl

/-- Article 9.3: the professors designated are appointed by Royal Decree, the King's act. -/
theorem r133_royal_decree_appoints_the_five_professors :
    r133route r133law r133professors (fun r =>
      r.appointment.appoint.value?.map (·.any (fun s => Same.same s r133king)) == some true) =
      true := by
  and_intros <;> rfl

/-- No text sets how the parties settle their joint proposal, and the Bureau of the Congress
designates only when no proposal comes in time, a later round. No lot, no vote and no election
is a step for the five professors: every step belongs to the decree or to the ninety days. -/
theorem r133_nothing_but_the_decree_for_the_five_professors :
    r133route r133law r133professors (fun r =>
      r.appointment.appoint.value?.map (·.all r133decree) == some true) = true := by
  and_intros <;> rfl

/-- No other body must approve a member of either route. -/
theorem r133_nobody_confirms_a_member :
    r133each r133law (fun r => r.appointment.confirm.value? == some []) = true := by
  and_intros <;> rfl

/-- Article 9.3: the members «continuarán en su mandato hasta la toma de posesión de la nueva
Junta Electoral Central, al inicio de la siguiente legislatura». The mandate is written, and no
length of time is. -/
theorem r133_mandate_has_no_length_in_time :
    r133each r133law (fun r => r.appointment.term.value?.map (·.term) == some none) = true := by
  and_intros <;> rfl

/-- Articles 9.2 and 9.3: a new board is designated after each constitutive session of the
Congress, and the members serve until it takes office. The mandate ends with the Congress's, or
with the legislature's. -/
theorem r133_mandate_ends_with_the_legislature :
    r133each r133law (fun r =>
      r.appointment.term.value?.map (·.endsWith) == some (some .lowerChamber) ||
        r.appointment.term.value?.map (·.endsWith) == some (some .legislature)) = true := by
  and_intros <;> rfl

/-- No text limits how many times a person may be a member. -/
theorem r133_no_limit_on_serving_again :
    r133each r133law (fun r => r.appointment.term.value?.map (·.limit) == some .unlimited) =
      true := by
  and_intros <;> rfl

/-- No text sets an age at which a member must leave the board. -/
theorem r133_no_age_ends_the_mandate :
    r133each r133law (fun r => r.appointment.term.value?.map (·.retirement) == some none) =
      true := by
  and_intros <;> rfl

/-- Article 16: the members «son inamovibles», and may only be suspended for electoral offences,
by the central board itself for its own members. No one removes a member for any reason: the
ways to remove are none, or the one for cause by the board's own decision. -/
theorem r133_nobody_removes_a_member_at_will :
    r133each r133law (fun r => r.appointment.remove.value?.map r133ousts == some true) = true := by
  and_intros <;> rfl

/-- The wording of 15 March 1991 of article 9 adds professors of political science and of
sociology and the president's exclusive dedication. Neither changes a part of the answer: that
day's answer is the answer of the day before. -/
theorem r133_wording_of_1991_changes_no_part_of_the_answer :
    (cell.standard r133second).2.value?.map (fun a =>
      (cell.standard r133before).2.value?.map (fun b => Same.same a b))
      = some (some true) := by
  and_intros <;> rfl

/-- In 2026 an election body still runs the elections. -/
theorem r133_an_election_body_runs_the_elections_in_2026 :
    (cell.standard r133late).2.value?.map (·.body.value?) = some (some .electionBody) := by
  and_intros <;> rfl

/-- In 2026 the routes are still two, of eight seats and of five, in either order. -/
theorem r133_eight_seats_and_five_in_2026 :
    (cell.standard r133late).2.value?.map (fun a =>
        a.routes.value?.map (·.map (·.seats.value?))) =
        some (some [some (.exactly 8), some (.exactly 5)]) ∨
      (cell.standard r133late).2.value?.map (fun a =>
        a.routes.value?.map (·.map (·.seats.value?))) =
        some (some [some (.exactly 5), some (.exactly 8)]) := by
  decide +kernel

/-- Article 9 has two wordings and article 16 one, and no later text in the mirror changes who
runs the elections or how the members come: the answer in 2026 is the answer of 21 June 1985. -/
theorem r133_answer_in_2026_is_that_of_21_june_1985 :
    (cell.standard r133late).2.value?.map (fun a =>
      (cell.standard r133law).2.value?.map (fun b => Same.same a b))
      = some (some true) := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovElectionsManagementBody
