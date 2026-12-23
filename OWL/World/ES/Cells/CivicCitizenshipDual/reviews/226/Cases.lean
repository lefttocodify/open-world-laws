import OWL.World.ES.Cells.CivicCitizenshipDual.Encoding

/-!
# Spain's dual citizenship: the cases of review 226

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipDual

open OWL OWL.Topics.Civic.Citizenship.Dual.V1

/-- 28 December 1978, the day before the Constitution came into force. -/
def r226_eve : Date := { year := 1978, month := 12, day := 28 }

/-- 29 December 1978, the first day of the cell. -/
def r226_first : Date := { year := 1978, month := 12, day := 29 }

/-- 18 August 1982, the last day of the wording of 1975. -/
def r226_last1975 : Date := { year := 1982, month := 8, day := 18 }

/-- 19 August 1982, the first day of the wording of 1982. -/
def r226_first1982 : Date := { year := 1982, month := 8, day := 19 }

/-- 6 January 1991, the last day of that wording. -/
def r226_last1982 : Date := { year := 1991, month := 1, day := 6 }

/-- 7 January 1991, the first day of the wording of 1991. -/
def r226_first1991 : Date := { year := 1991, month := 1, day := 7 }

/-- 8 January 2003, the last day of that wording. -/
def r226_last1991 : Date := { year := 2003, month := 1, day := 8 }

/-- 9 January 2003, the first day of the wording of 2003. -/
def r226_first2003 : Date := { year := 2003, month := 1, day := 9 }

/-- 30 September 2015, the last day of article 23 as worded in 2003. -/
def r226_last2003 : Date := { year := 2015, month := 9, day := 30 }

/-- 1 October 2015, the first day of article 23 as worded in 2015. -/
def r226_first2015 : Date := { year := 2015, month := 10, day := 1 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r226_in2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The other country is an Ibero-American one, with no treaty. -/
def r226_listed : Local :=
  { listed := true, treaty := false, linked := false, war := false, minor := false,
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false,
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The other country has a treaty and is not in the Code's list. -/
def r226_treaty : Local :=
  { listed := false, treaty := true, linked := false, war := false, minor := false,
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false,
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- Spain is at war. -/
def r226_war : Local :=
  { listed := false, treaty := false, linked := false, war := true, minor := false,
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false,
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- Spain is at war, and the person uses only the foreign nationality. -/
def r226_warExclusive : Local :=
  { listed := false, treaty := false, linked := false, war := true, minor := false,
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false,
    derived := false, young := false, sephardic := false, extended := false, exclusive := true }

/-- The citizen is under eighteen and not emancipated. -/
def r226_minor : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := true,
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false,
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The citizen is under eighteen and emancipated. -/
def r226_emancipated : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false,
    emancipated := true, home := false, recent := false, conscript := false, emigrant := false,
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The citizen lives in Spain. -/
def r226_home : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false,
    emancipated := false, home := true, recent := false, conscript := false, emigrant := false,
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The citizen has lived abroad for less than three years. -/
def r226_recent : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false,
    emancipated := false, home := false, recent := true, conscript := false, emigrant := false,
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The citizen is subject to active military service. -/
def r226_conscript : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false,
    emancipated := false, home := false, recent := false, conscript := true, emigrant := false,
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The citizen acquired the other nationality by reason of emigration. -/
def r226_emigrant : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false,
    emancipated := false, home := false, recent := false, conscript := false, emigrant := true,
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The applicant is under fourteen, or cannot make a declaration. -/
def r226_young : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false,
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false,
    derived := false, young := true, sephardic := false, extended := false, exclusive := false }

/-- The applicant is a Sephardic person originating from Spain. -/
def r226_sephardic : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false,
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false,
    derived := false, young := false, sephardic := true, extended := false, exclusive := false }

/-- The person uses only the foreign nationality held since birth. -/
def r226_exclusive : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false,
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false,
    derived := false, young := false, sephardic := false, extended := false, exclusive := true }

/-- The day before the Constitution is outside the cell. -/
theorem r226_eve_is_outside :
    (cell.standard r226_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 22 as worded in 1975 asks for an age that one under eighteen does not have. -/
theorem r226_minor_keeps_in_1978 :
    ((cell.fire r226_first r226_minor).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- The same article asks for eighteen years even of the emancipated. -/
theorem r226_emancipated_minor_keeps_in_1978 :
    ((cell.fire r226_first r226_emancipated).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- The same article asks for residence outside Spain. -/
theorem r226_at_home_keeps_in_1978 :
    ((cell.fire r226_first r226_home).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- The same article asks for three years outside Spain, on its last day. -/
theorem r226_recent_keeps_to_1982 :
    ((cell.fire r226_last1975 r226_recent).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- The same article keeps those subject to active military service. -/
theorem r226_conscript_keeps_in_1978 :
    ((cell.fire r226_first r226_conscript).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- No loss by another nationality if Spain is at war. -/
theorem r226_war_keeps_in_1978 :
    ((cell.fire r226_first r226_war).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- Article 19 as worded in 1978: «La renuncia previa a la nacionalidad anterior». -/
theorem r226_renounces_on_the_first_day :
    ((cell.standard r226_first).2.bind (·.naturalising)).value? = some true := by
  and_intros <;> rfl

/-- Articles 22 and 23 as worded in 1975 list no loss for holding both from birth. -/
theorem r226_both_from_birth_in_1978 :
    ((cell.standard r226_first).2.bind (·.fromBirth)).value? = some true := by
  and_intros <;> rfl

/-- One not emancipated is outside the loss. -/
theorem r226_minor_keeps_from_1982 :
    ((cell.fire r226_first1982 r226_minor).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- One who lives in Spain is outside the loss. -/
theorem r226_at_home_keeps_from_1982 :
    ((cell.fire r226_first1982 r226_home).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- The wording of 1982 asks for three years of residence abroad before. -/
theorem r226_recent_keeps_to_1991 :
    ((cell.fire r226_last1982 r226_recent).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- No loss «cuando justifiquen» before the register that it was by reason of emigration. -/
theorem r226_emigrant_must_justify_from_1982 :
    ((cell.fire r226_first1982 r226_emigrant).2.bind (·.acquiring)).value? = some .losesUnless := by
  and_intros <;> rfl

/-- No loss if Spain is at war. -/
theorem r226_war_keeps_from_1982 :
    ((cell.fire r226_first1982 r226_war).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- The nationality of a listed country takes away that of origin only by an express declaration. -/
theorem r226_listed_keeps_from_1982 :
    ((cell.fire r226_first1982 r226_listed).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- The same holds for countries with a treaty of dual nationality. -/
theorem r226_treaty_keeps_from_1982 :
    ((cell.fire r226_first1982 r226_treaty).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- Article 20 as worded in 1982, to which articles 21 and 22 refer: a declaration of
renunciation. -/
theorem r226_renounces_from_1982 :
    ((cell.standard r226_first1982).2.bind (·.naturalising)).value? = some true := by
  and_intros <;> rfl

/-- The wording of 1982 frees no country's nationals from it. -/
theorem r226_listed_renounces_in_1982 :
    ((cell.fire r226_last1982 r226_listed).2.bind (·.naturalising)).value? = some true := by
  and_intros <;> rfl

/-- Article 23 as worded in 1982: lost only by an express renunciation. -/
theorem r226_both_from_birth_from_1982 :
    ((cell.standard r226_first1982).2.bind (·.fromBirth)).value? = some true := by
  and_intros <;> rfl

/-- That wording has no loss by using only the foreign nationality. -/
theorem r226_exclusive_use_keeps_both_in_1982 :
    ((cell.fire r226_last1982 r226_exclusive).2.bind (·.fromBirth)).value? = some true := by
  and_intros <;> rfl

/-- Article 24 as worded in 1991: lost three years after the other is acquired. -/
theorem r226_loses_from_1991 :
    ((cell.standard r226_first1991).2.bind (·.acquiring)).value? = some .loses := by
  and_intros <;> rfl

/-- The wording of 1991 asks for no residence abroad before. -/
theorem r226_recent_loses_from_1991 :
    ((cell.fire r226_first1991 r226_recent).2.bind (·.acquiring)).value? = some .loses := by
  and_intros <;> rfl

/-- The wording of 1991 has no rule for emigration. -/
theorem r226_emigrant_loses_from_1991 :
    ((cell.fire r226_first1991 r226_emigrant).2.bind (·.acquiring)).value? = some .loses := by
  and_intros <;> rfl

/-- It asks for habitual residence abroad. -/
theorem r226_at_home_keeps_from_1991 :
    ((cell.fire r226_first1991 r226_home).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- The nationality of a listed country «no es bastante». -/
theorem r226_listed_keeps_from_1991 :
    ((cell.fire r226_first1991 r226_listed).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- Article 24.4: no loss if Spain is at war. -/
theorem r226_war_keeps_from_1991 :
    ((cell.fire r226_first1991 r226_war).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- Article 23 b) as worded in 1991. -/
theorem r226_renounces_from_1991 :
    ((cell.standard r226_first1991).2.bind (·.naturalising)).value? = some true := by
  and_intros <;> rfl

/-- The same letter frees the nationals of the listed countries. -/
theorem r226_listed_need_not_renounce_from_1991 :
    ((cell.fire r226_first1991 r226_listed).2.bind (·.naturalising)).value? = some false := by
  and_intros <;> rfl

/-- It asks it of «la misma persona», the one over fourteen and able to declare. -/
theorem r226_young_need_not_renounce_from_1991 :
    ((cell.fire r226_first1991 r226_young).2.bind (·.naturalising)).value? = some false := by
  and_intros <;> rfl

/-- Article 24.1 as worded in 1991: lost by using only the foreign nationality. -/
theorem r226_exclusive_use_loses_from_1991 :
    ((cell.fire r226_first1991 r226_exclusive).2.bind (·.fromBirth)).value? = some false := by
  and_intros <;> rfl

/-- Article 24.4: nothing in the article takes it away in war. -/
theorem r226_exclusive_use_in_war_keeps_from_1991 :
    ((cell.fire r226_first1991 r226_warExclusive).2.bind (·.fromBirth)).value? = some true := by
  and_intros <;> rfl

/-- One who does not use only the foreign nationality keeps both. -/
theorem r226_both_from_birth_in_1991 :
    ((cell.standard r226_first1991).2.bind (·.fromBirth)).value? = some true := by
  and_intros <;> rfl

/-- The last day without a declaration to keep it. -/
theorem r226_loses_to_2003 :
    ((cell.standard r226_last1991).2.bind (·.acquiring)).value? = some .loses := by
  and_intros <;> rfl

/-- Article 24.1 as worded in 2003: «podrán evitar la pérdida» by a declaration. -/
theorem r226_may_declare_from_2003 :
    ((cell.standard r226_first2003).2.bind (·.acquiring)).value? = some .losesUnless := by
  and_intros <;> rfl

/-- The same for one who moved abroad less than three years before. -/
theorem r226_recent_may_declare_from_2003 :
    ((cell.fire r226_first2003 r226_recent).2.bind (·.acquiring)).value? = some .losesUnless := by
  and_intros <;> rfl

/-- Article 23 b) as worded in 2003 does not name the Sephardic. -/
theorem r226_sephardic_renounces_to_2015 :
    ((cell.fire r226_last2003 r226_sephardic).2.bind (·.naturalising)).value? = some true := by
  and_intros <;> rfl

/-- Article 23 b) as worded in 2015 adds «los sefardíes originarios de España». -/
theorem r226_sephardic_need_not_renounce_from_2015 :
    ((cell.fire r226_first2015 r226_sephardic).2.bind (·.naturalising)).value? = some false := by
  and_intros <;> rfl

/-- The rule in 2026. -/
theorem r226_may_declare_in_2026 :
    ((cell.standard r226_in2026).2.bind (·.acquiring)).value? = some .losesUnless := by
  and_intros <;> rfl

/-- In 2026 one not emancipated is outside the loss. -/
theorem r226_minor_keeps_in_2026 :
    ((cell.fire r226_in2026 r226_minor).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- In 2026 the nationality of a listed country is not enough. -/
theorem r226_listed_keeps_in_2026 :
    ((cell.fire r226_in2026 r226_listed).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- In 2026 the applicant declares a renunciation. -/
theorem r226_renounces_in_2026 :
    ((cell.standard r226_in2026).2.bind (·.naturalising)).value? = some true := by
  and_intros <;> rfl

/-- In 2026 one who uses both keeps both. -/
theorem r226_both_from_birth_in_2026 :
    ((cell.standard r226_in2026).2.bind (·.fromBirth)).value? = some true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicCitizenshipDual
