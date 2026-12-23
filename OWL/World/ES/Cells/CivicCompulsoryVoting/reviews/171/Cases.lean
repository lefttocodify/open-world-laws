import OWL.World.ES.Cells.CivicCompulsoryVoting.Encoding

/-!
# Spain's compulsory voting: the cases of review 171

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
articles 23 and 68 and its eighth transitional provision, and the Organic Law 5/1985 on the
general electoral regime, articles 2, 3, 5, 146 and 153, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.CivicCompulsoryVoting

open OWL OWL.Topics.Civic.CompulsoryVoting.V1

/-- Whether the cell answers, on a day, that voting is a right and not a duty. -/
def r171free : Date → Bool := fun d =>
  (cell.standard d).2.value?.map (fun a => a.duty == .voluntary) == some true

/-- Whether the cell gives, on a day, no answer that makes voting a duty: it answers that
voting is voluntary, or it gives no answer. The form for a day on which a law in force is not
in the mirror. -/
def r171unless : Date → Bool := fun d =>
  !((cell.standard d).2.value?.map (fun a => a.duty == .voluntary) == some false)

/-- Whether the cell says, on a day, that no written rule answers the question. -/
def r171silent : Date → Bool := fun d =>
  Same.same (cell.standard d).2 (.noRule ["x"] [])

/-- The day before the Constitution: 28 December 1978. -/
def r171eve : Date := { year := 1978, month := 12, day := 28 }

/-- The first day of the Constitution: 29 December 1978. -/
def r171first : Date := { year := 1978, month := 12, day := 29 }

/-- The last day before the Organic Law 5/1985: 20 June 1985. -/
def r171old : Date := { year := 1985, month := 6, day := 20 }

/-- The first day of the Organic Law 5/1985: 21 June 1985. -/
def r171law : Date := { year := 1985, month := 6, day := 21 }

/-- The day of the second wording of articles 2 and 146 of the Organic Law 5/1985: 30 January
2011. -/
def r171y2011 : Date := { year := 2011, month := 1, day := 30 }

/-- The last day before the Workers' Statute of 2015: 12 November 2015. -/
def r171before : Date := { year := 2015, month := 11, day := 12 }

/-- The first day of the Workers' Statute of 2015: 13 November 2015. -/
def r171statute : Date := { year := 2015, month := 11, day := 13 }

/-- The last day of the first wording of article 3 of the Organic Law 5/1985: 6 December 2018. -/
def r171y2018 : Date := { year := 2018, month := 12, day := 6 }

/-- The day of the second wording of article 3 of the Organic Law 5/1985: 7 December 2018. -/
def r171free2018 : Date := { year := 2018, month := 12, day := 7 }

/-- The last day of 2026. -/
def r171last : Date := { year := 2026, month := 12, day := 31 }

/-- The Constitution is in force from 29 December 1978, and the cell covers from that day. The
day before is outside it. -/
theorem r171_day_before_the_constitution_is_outside :
    (cell.standard r171eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The first day is inside the cell. -/
theorem r171_first_day_of_the_constitution_is_inside :
    ((cell.standard r171first).1 == "outside-coverage") = false := by
  and_intros <;> rfl

/-- Article 23.1 of the Constitution: «Los ciudadanos tienen el derecho a participar en los
asuntos públicos, directamente o por medio de representantes, libremente elegidos en elecciones
periódicas por sufragio universal.» The Constitution gives a right and makes no duty of it.
Until the electoral law, elections followed earlier rules that the mirror does not hold, so on
the first day the cell answers that voting is voluntary or gives no answer. -/
theorem r171_no_duty_on_the_first_day_where_the_cell_answers :
    r171unless r171first = true := by
  and_intros <;> rfl

/-- The same on the last day before the Organic Law 5/1985. -/
theorem r171_no_duty_on_20_june_1985_where_the_cell_answers :
    r171unless r171old = true := by
  and_intros <;> rfl

/-- The topic takes silence as a voluntary vote, citing the provision that gives the right to
vote, which article 23.1 of the Constitution does: on the first day the cell does not answer
that no written rule exists. -/
theorem r171_first_day_is_not_silence :
    r171silent r171first = false := by
  and_intros <;> rfl

/-- Article 5 of the Organic Law 5/1985: «Nadie puede ser obligado o coaccionado bajo ningún
pretexto en el ejercicio de su derecho de sufragio, ni a revelar su voto.» From the first day
of that law voting is a right and not a duty. -/
theorem r171_voting_is_voluntary_on_21_june_1985 :
    r171free r171law = true := by
  and_intros <;> rfl

/-- The second wordings of articles 2 and 146 of the Organic Law 5/1985 make no duty of the
vote. Article 146.1 b) punishes those who press on voters «para que no usen de su derecho, lo
ejerciten contra su voluntad o descubran el secreto de voto». -/
theorem r171_voting_is_voluntary_on_30_january_2011 :
    r171free r171y2011 = true := by
  and_intros <;> rfl

/-- The last day before the Workers' Statute of 2015. -/
theorem r171_voting_is_voluntary_on_12_november_2015 :
    r171free r171before = true := by
  and_intros <;> rfl

/-- Article 37.3 d) of the Workers' Statute gives paid leave «para el cumplimiento de un deber
inexcusable de carácter público y personal, comprendido el ejercicio del sufragio activo». It
gives the worker a leave and puts no duty on the voter, so the answer on its first day is the
answer of the day before. -/
theorem r171_leave_to_vote_makes_no_duty_on_13_november_2015 :
    r171free r171statute = true := by
  and_intros <;> rfl

/-- The last day of the first wording of article 3 of the Organic Law 5/1985. -/
theorem r171_voting_is_voluntary_on_6_december_2018 :
    r171free r171y2018 = true := by
  and_intros <;> rfl

/-- Article 3.2 of the Organic Law 5/1985, in the wording of 7 December 2018: «Toda persona
podrá ejercer su derecho de sufragio activo, consciente, libre y voluntariamente, cualquiera
que sea su forma de comunicarlo y con los medios de apoyo que requiera.» -/
theorem r171_voting_is_voluntary_on_7_december_2018 :
    r171free r171free2018 = true := by
  and_intros <;> rfl

/-- At the end of 2026 voting is a right and not a duty. -/
theorem r171_voting_is_voluntary_at_the_end_of_2026 :
    r171free r171last = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicCompulsoryVoting
