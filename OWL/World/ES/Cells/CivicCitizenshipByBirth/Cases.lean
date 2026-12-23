import OWL.World.ES.Cells.CivicCitizenshipByBirth.Encoding

/-!
# Spain's citizenship by birth: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipByBirth

open OWL OWL.Topics.Civic.Citizenship.ByBirth.V1

/-- The first day of the cell, the day the Constitution came into force. -/
def opening : Date := { year := 1978, month := 12, day := 29 }

/-- The last day of article 17 as worded in 1954. -/
def eve : Date := { year := 1982, month := 8, day := 18 }

/-- The first day of article 17 as worded on 19 August 1982. -/
def reform : Date := { year := 1982, month := 8, day := 19 }

/-- The last day of article 17 as worded on 19 August 1982. -/
def close : Date := { year := 1991, month := 1, day := 6 }

/-- The first day of article 17 as worded on 7 January 1991. -/
def current : Date := { year := 1991, month := 1, day := 7 }

/-- A day in December 2026. -/
def later : Date := { year := 2026, month := 12, day := 11 }

/-- A child born in Spain to a foreign parent in the diplomatic service. -/
def diplomat : Local := { service := .diplomatic, late := false, apart := false }

/-- A child born in Spain to a foreign parent in the consular service. -/
def consul : Local := { service := .consular, late := false, apart := false }

/-- A person whose filiation, or birth in Spain, was determined after the age of eighteen. -/
def adult : Local := { service := .ordinary, late := true, apart := false }

/-- The child of a Spanish mother of whom it is known that they do not follow the foreign father's
nationality. -/
def apartChild : Local := { service := .ordinary, late := false, apart := true }

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The standard question on the first day: birth in Spain makes a citizen on a condition, the
child of a Spanish father is Spanish, and the child of a Spanish mother waits. -/
theorem standard_child_on_the_first_day :
    (cell.standard opening).1 = "wording-1954" ∧
    (cell.standard opening).2 =
      .determined
        { soil := .determined .conditional [soil1954]
          throughMother := .undetermined [fatherLaw, repealed]
          throughFather := .determined true [father1954] }
        [law, father1954, mother1954, soil1954] := by
  and_intros <;> rfl

/-- From 29 December 1978 to 18 August 1982 the child of a Spanish mother and a foreign father
waits for the law of the father's nationality and for a person to say whether the Constitution
repealed the condition that turns on it: the answer is neither true nor false. -/
theorem mother_neither_true_nor_false_until_august_1982 :
    (cell.standard opening).2.bind (·.throughMother) = .undetermined [fatherLaw, repealed] ∧
    ((cell.standard opening).2.bind (·.throughMother)).value? = none ∧
    (cell.standard eve).2.bind (·.throughMother) = .undetermined [fatherLaw, repealed] ∧
    ((cell.standard eve).2.bind (·.throughMother)).value? = none ∧
    humanPoints (cell.standard opening).2 = [repealed] := by
  and_intros <;> rfl

/-- The wording of 19 August 1982 starts that day: the child of a Spanish mother or father is
Spanish, and birth in Spain to foreign parents needs a parent born in Spain. -/
theorem wording_of_19_august_1982 :
    (cell.standard eve).1 = "wording-1954" ∧
    (cell.standard reform).1 = "wording-1982" ∧
    (cell.standard reform).2 =
      .determined
        { soil := .determined .conditional [soil1982]
          throughMother := .determined true [descent1982]
          throughFather := .determined true [descent1982] }
        [law, descent1982, soil1982] := by
  and_intros <;> rfl

/-- The wording of 7 January 1991 starts that day, with the same answer in new words. -/
theorem wording_of_7_january_1991 :
    (cell.standard close).1 = "wording-1982" ∧
    (cell.standard current).1 = "wording-1991" ∧
    (cell.standard current).2 =
      .determined
        { soil := .determined .conditional [soil1991]
          throughMother := .determined true [descent1991]
          throughFather := .determined true [descent1991] }
        [law, descent1991, soil1991] := by
  and_intros <;> rfl

/-- Today descent runs through either parent, and both answers cite article 17.1 a). -/
theorem descent_through_either_parent_today :
    (cell.standard later).1 = "wording-1991" ∧
    (cell.standard later).2.bind (·.throughMother) = .determined true [descent1991] ∧
    (cell.standard later).2.bind (·.throughFather) = .determined true [descent1991] := by
  and_intros <;> rfl

/-- Birth in Spain makes a citizen only on a condition in every wording, never whoever the
parents are. -/
theorem soil_is_conditional_in_every_wording :
    (cell.standard opening).2.bind (·.soil) = .determined .conditional [soil1954] ∧
    (cell.standard reform).2.bind (·.soil) = .determined .conditional [soil1982] ∧
    (cell.standard later).2.bind (·.soil) = .determined .conditional [soil1991] ∧
    Same.same ((cell.standard later).2.bind (·.soil))
      (.determined .unconditional [soil1991]) = false := by
  and_intros <;> rfl

/-- From 19 August 1982 nothing is left open or to a person. -/
theorem nothing_left_open_since_1982 :
    blockersOf (cell.standard reform).2 = [] ∧
    blockersOf (cell.standard close).2 = [] ∧
    blockersOf (cell.standard later).2 = [] := by
  and_intros <;> rfl

/-- Until 18 August 1982, birth in Spain gives nothing to the child of foreign diplomats, and the
rest of the answer is the standard one. -/
theorem diplomat_child_gets_nothing_from_soil_until_august_1982 :
    (cell.fire opening diplomat).1 = "diplomatic" ∧
    (cell.fire opening diplomat).2 =
      .determined
        { soil := .determined .none [diplomats1954]
          throughMother := .undetermined [fatherLaw, repealed]
          throughFather := .determined true [father1954] }
        [law, father1954, mother1954, diplomats1954] ∧
    (cell.fire eve diplomat).1 = "diplomatic" := by
  and_intros <;> rfl

/-- The wording of 1954 excepts diplomats only: the child of a foreign consul gets the standard
answer until 18 August 1982, and nothing from birth in Spain from 19 August 1982. -/
theorem consul_child_excepted_from_19_august_1982 :
    (cell.fire eve consul).1 = "wording-1954" ∧
    (cell.fire eve consul).2.bind (·.soil) = .determined .conditional [soil1954] ∧
    (cell.fire reform consul).1 = "diplomatic-or-consular" ∧
    (cell.fire reform consul).2.bind (·.soil) = .determined .none [service1982] := by
  and_intros <;> rfl

/-- From 19 August 1982 to 6 January 1991, the child of a foreign diplomat gets nothing from birth
in Spain, and descent runs through either parent. -/
theorem diplomat_child_under_the_wording_of_1982 :
    (cell.fire reform diplomat).1 = "diplomatic-or-consular" ∧
    (cell.fire close diplomat).2 =
      .determined
        { soil := .determined .none [service1982]
          throughMother := .determined true [descent1982]
          throughFather := .determined true [descent1982] }
        [law, descent1982, service1982] := by
  and_intros <;> rfl

/-- From 7 January 1991, the child of a diplomatic or consular official accredited in Spain gets
nothing from birth in Spain. -/
theorem service_child_under_the_wording_of_1991 :
    (cell.fire current consul).1 = "diplomatic-or-consular" ∧
    (cell.fire later diplomat).2 =
      .determined
        { soil := .determined .none [service1991]
          throughMother := .determined true [descent1991]
          throughFather := .determined true [descent1991] }
        [law, descent1991, service1991] := by
  and_intros <;> rfl

/-- From 7 January 1991, a filiation or a birth in Spain determined after eighteen makes no one
Spanish by itself. On 6 January 1991 the wording of 1982 gave such a person the standard
answer. -/
theorem late_determination_from_7_january_1991 :
    (cell.fire close adult).1 = "wording-1982" ∧
    (cell.fire current adult).1 = "late-determination" ∧
    (cell.fire later adult).2 =
      .determined
        { soil := .determined .none [late1991]
          throughMother := .determined false [late1991]
          throughFather := .determined false [late1991] }
        [law, late1991] := by
  and_intros <;> rfl

/-- A diplomat's child whose birth in Spain is determined after eighteen: article 17.2 answers,
and gives nothing from birth in Spain either. -/
theorem late_comes_before_service :
    (cell.fire later { service := .diplomatic, late := true, apart := false }).1 =
      "late-determination" := by
  and_intros <;> rfl

/-- Until 18 August 1982, the child of a Spanish mother who, it is known, does not follow the
foreign father's nationality is Spanish; from 19 August 1982 the wording of 1982 answers. -/
theorem mother_gives_nationality_apart_from_father_until_august_1982 :
    (cell.fire opening apartChild).1 = "apart-from-father" ∧
    (cell.fire eve apartChild).2 =
      .determined
        { soil := .determined .conditional [soil1954]
          throughMother := .determined true [mother1954]
          throughFather := .determined true [father1954] }
        [law, father1954, mother1954, soil1954] ∧
    (cell.fire reform apartChild).1 = "wording-1982" := by
  and_intros <;> rfl

/-- The child of a Spanish mother is not a child of foreign parents, so the mother's exception
answers where the diplomatic fact holds too. -/
theorem mother_comes_before_diplomat :
    (cell.fire opening { service := .diplomatic, late := false, apart := true }).1 =
      "apart-from-father" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicCitizenshipByBirth
