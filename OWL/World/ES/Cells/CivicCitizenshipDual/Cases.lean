import OWL.World.ES.Cells.CivicCitizenshipDual.Encoding

/-!
# Spain's dual citizenship: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipDual

open OWL OWL.Topics.Civic.Citizenship.Dual.V1

/-- The first day of the cell, the day the Constitution came into force. -/
def opening : Date := { year := 1978, month := 12, day := 29 }

/-- The last day of article 22 as worded in 1975. -/
def eve1982 : Date := { year := 1982, month := 8, day := 18 }

/-- The first day of article 23 as worded on 19 August 1982. -/
def day1982 : Date := { year := 1982, month := 8, day := 19 }

/-- The last day of article 23 as worded on 19 August 1982. -/
def eve1991 : Date := { year := 1991, month := 1, day := 6 }

/-- The first day of article 24 as worded on 7 January 1991. -/
def day1991 : Date := { year := 1991, month := 1, day := 7 }

/-- The last day of article 24 as worded on 7 January 1991. -/
def eve2003 : Date := { year := 2003, month := 1, day := 8 }

/-- The first day of article 24 as worded on 9 January 2003. -/
def day2003 : Date := { year := 2003, month := 1, day := 9 }

/-- The last day of article 23 as worded on 9 January 2003. -/
def eve2015 : Date := { year := 2015, month := 9, day := 30 }

/-- The first day of article 23 as worded on 1 October 2015, which adds the Sephardic exemption.
-/
def day2015 : Date := { year := 2015, month := 10, day := 1 }

/-- A day in December 2026. -/
def later : Date := { year := 2026, month := 12, day := 11 }

/-- The other nationality is that of a country the Civil Code lists. -/
def listedCountry : Local :=
  { listed := true, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The other nationality is that of a country with a treaty of dual nationality, which the
Code does not list. -/
def treatyCountry : Local :=
  { listed := false, treaty := true, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The other nationality is that of a country with a particular link with Spain, which the
Code does not list and with which Spain has no treaty. -/
def linkedCountry : Local :=
  { listed := false, treaty := false, linked := true, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- Spain is at war on the day asked. -/
def wartime : Local :=
  { listed := false, treaty := false, linked := false, war := true, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The citizen who acquires another nationality is under eighteen and not emancipated. -/
def minorOnly : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := true
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The citizen who acquires another nationality is under eighteen and emancipated. -/
def emancipatedOnly : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false
    emancipated := true, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The citizen who acquires another nationality lives in Spain. -/
def homeOnly : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := true, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The citizen lives abroad, but had not lived outside Spain for the three years before. -/
def recentOnly : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := true, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The citizen is a man in active military service, without the Government's dispensation. -/
def conscriptOnly : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := true, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The citizen, abroad for three years, acquired the other nationality by reason of
emigration. -/
def emigrantOnly : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := true
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- The citizen is a Spaniard not of origin, and the other country is in no class. -/
def derivedOnly : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := true, young := false, sephardic := false, extended := false, exclusive := false }

/-- A Spaniard not of origin acquires the nationality of a listed country. -/
def derivedListed : Local :=
  { listed := true, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := true, young := false, sephardic := false, extended := false, exclusive := false }

/-- A Spaniard not of origin acquires the nationality of a country with a treaty. -/
def derivedTreaty : Local :=
  { listed := false, treaty := true, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := true, young := false, sephardic := false, extended := false, exclusive := false }

/-- A Spaniard not of origin acquires the nationality of a country with a particular link. -/
def derivedLinked : Local :=
  { listed := false, treaty := false, linked := true, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := true, young := false, sephardic := false, extended := false, exclusive := false }

/-- The foreign national who is naturalised is under fourteen. -/
def youngOnly : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := true, sephardic := false, extended := false, exclusive := false }

/-- The foreign national who is naturalised is a Sephardic person originating from Spain. -/
def sephardicOnly : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := true, extended := false, exclusive := false }

/-- The foreign national is a child to whom a parent's naturalisation extends. -/
def extendedOnly : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := true, exclusive := false }

/-- The person with two nationalities from birth uses only the foreign one, abroad. -/
def exclusiveOnly : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := true }

/-- The other country is listed and has a treaty of dual nationality with Spain. -/
def listedTreaty : Local :=
  { listed := true, treaty := true, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- A citizen under eighteen and not emancipated acquires the nationality of a listed country. -/
def minorListed : Local :=
  { listed := true, treaty := false, linked := false, war := false, minor := true
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- Spain is at war, and the other country is listed. -/
def wartimeListed : Local :=
  { listed := true, treaty := false, linked := false, war := true, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := false }

/-- Spain is at war, and the person with two nationalities uses only the foreign one. -/
def wartimeExclusive : Local :=
  { listed := false, treaty := false, linked := false, war := true, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := true }

/-- The person with two nationalities uses only the foreign one, of a country with a treaty. -/
def treatyExclusive : Local :=
  { listed := false, treaty := true, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := true }

/-- A foreign national under fourteen, of a country with a treaty, is naturalised. -/
def treatyYoung : Local :=
  { listed := false, treaty := true, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := true, sephardic := false, extended := false, exclusive := false }

/-- A Sephardic person under fourteen is naturalised. -/
def youngSephardic : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := true, sephardic := true, extended := false, exclusive := false }

/-- A Sephardic person who is a national of a listed country is naturalised. -/
def listedSephardic : Local :=
  { listed := true, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := true, extended := false, exclusive := false }

/-- A child of a listed country's national, to whom the naturalisation extends. -/
def listedExtended : Local :=
  { listed := true, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := true, exclusive := false }

/-- A citizen under eighteen acquires another nationality, and a Sephardic person is
naturalised. -/
def minorSephardic : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := true
    emancipated := false, home := false, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := true, extended := false, exclusive := false }

/-- A citizen who lives in Spain acquires another nationality, and a person with two
nationalities from birth uses only the foreign one. -/
def homeExclusive : Local :=
  { listed := false, treaty := false, linked := false, war := false, minor := false
    emancipated := false, home := true, recent := false, conscript := false, emigrant := false
    derived := false, young := false, sephardic := false, extended := false, exclusive := true }

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The standard question on the first day: the loss waits for two facts, a naturalised foreigner
renounces their nationality, and a person with two nationalities from birth keeps both. -/
theorem standard_question_on_the_first_day :
    (cell.standard opening).1 = "wording-1975" ∧
    (cell.standard opening).2 =
      .determined
        { acquiring := .undetermined [abroad, service]
          naturalising := .determined true [renounce1978]
          fromBirth := .determined true [loss1975, also1975] }
        [law, loss1975, effects1975, renounce1978] := by
  and_intros <;> rfl

/-- Until 18 August 1982 the loss waits for the three years abroad and for whether the citizen is
a man in active military service: the answer is none of the four consequences, and nothing is left
to a person. -/
theorem acquiring_waits_for_two_facts_until_august_1982 :
    (cell.standard opening).2.bind (·.acquiring) = .undetermined [abroad, service] ∧
    ((cell.standard opening).2.bind (·.acquiring)).value? = none ∧
    (cell.standard eve1982).1 = "wording-1975" ∧
    (cell.standard eve1982).2.bind (·.acquiring) = .undetermined [abroad, service] ∧
    humanPoints (cell.standard opening).2 = [] := by
  and_intros <;> rfl

/-- From 29 December 1978 to 18 August 1982, an Ibero-American country or the Philippines: both
the loss and the renunciation turn on the agreements, and the loss on article 11.3 too. -/
theorem listed_from_1978 :
    cell.fire opening listedCountry =
      ("listed-country",
        .determined
          { acquiring := .undetermined [agreements, constitution]
            naturalising := .undetermined [agreements]
            fromBirth := .determined true [loss1975, also1975] }
          [agreed1975, correlative1975, renounce1978, treaties]) ∧
    (cell.fire eve1982 listedCountry).1 = "listed-country" ∧
    humanPoints (cell.fire opening listedCountry).2 = [constitution] := by
  and_intros <;> rfl

/-- The wording of 19 August 1982 starts that day: the loss waits for the three years abroad, and
a person decides whether the acquisition was by reason of emigration. -/
theorem wording_of_19_august_1982 :
    (cell.standard day1982).1 = "wording-1982" ∧
    (cell.standard day1982).2 =
      .determined
        { acquiring := .undetermined [threeYears, emigration]
          naturalising := .determined true [renounce1982, residence1982]
          fromBirth := .determined true [minor1982] }
        [law, loss1982, minor1982, renounce1982, residence1982] ∧
    (cell.standard eve1991).1 = "wording-1982" ∧
    humanPoints (cell.standard day1982).2 = [emigration] := by
  and_intros <;> rfl

/-- From 19 August 1982 to 6 January 1991, a listed country: the citizen keeps the nationality,
and a naturalised foreigner still renounces theirs. -/
theorem listed_from_19_august_1982 :
    cell.fire day1982 listedCountry =
      ("listed-country",
        .determined
          { acquiring := .determined .keeps [listed1982]
            naturalising := .determined true [renounce1982, residence1982]
            fromBirth := .determined true [minor1982] }
          [listed1982, renounce1982, residence1982, minor1982]) ∧
    (cell.fire eve1991 listedCountry).1 = "listed-country" := by
  and_intros <;> rfl

/-- The wording of 7 January 1991 starts that day: the loss follows, with nothing the citizen can
do. -/
theorem wording_of_7_january_1991 :
    (cell.standard day1991).1 = "wording-1991" ∧
    (cell.standard day1991).2 =
      .determined
        { acquiring := .determined .loses [loss1991, three1991]
          naturalising := .determined true [common1991, renounce1991]
          fromBirth := .determined true [loss1991] }
        [law, loss1991, three1991, common1991, renounce1991] ∧
    (cell.standard eve2003).1 = "wording-1991" := by
  and_intros <;> rfl

/-- From 7 January 1991 to 8 January 2003, a listed country: the citizen keeps the nationality,
and a naturalised national of it need not renounce theirs. -/
theorem listed_from_7_january_1991 :
    cell.fire day1991 listedCountry =
      ("listed-country",
        .determined
          { acquiring := .determined .keeps [listed1991]
            naturalising := .determined false [common1991, renounce1991, exempt1991, listed1991]
            fromBirth := .determined true [loss1991] }
          [listed1991, common1991, renounce1991, exempt1991, loss1991]) ∧
    (cell.fire eve2003 listedCountry).1 = "listed-country" := by
  and_intros <;> rfl

/-- The wording of 9 January 2003 starts that day: a declaration within the three years keeps the
nationality. Its version ends on 30 September 2015, the eve of the wording of article 23 that adds
the Sephardic exemption. -/
theorem wording_of_9_january_2003 :
    (cell.standard day2003).1 = "wording-2003" ∧
    (cell.standard day2003).2 =
      .determined
        { acquiring := .determined .losesUnless [loss2003, three2003, keep2003]
          naturalising := .determined true [common2003, renounce2003]
          fromBirth := .determined true [loss2003, abroad2003] }
        [law, loss2003, three2003, keep2003, common2003, renounce2003, abroad2003] ∧
    (cell.standard eve2015).1 = "wording-2003" := by
  and_intros <;> rfl

/-- Article 23 as worded on 1 October 2015 starts a version that day, for the Sephardic class it
adds. The standard question gets the same answer as the day before, citing the new wording. -/
theorem wording_of_1_october_2015 :
    (cell.standard day2015).1 = "wording-2015" ∧
    (cell.standard day2015).2 =
      .determined
        { acquiring := .determined .losesUnless [loss2003, three2003, keep2003]
          naturalising := .determined true [common2015, renounce2015]
          fromBirth := .determined true [loss2003, abroad2003] }
        [law, loss2003, three2003, keep2003, common2015, renounce2015, abroad2003] ∧
    Same.same (cell.standard eve2015).2 (cell.standard day2015).2 = true ∧
    (cell.standard later).1 = "wording-2015" := by
  and_intros <;> rfl

/-- From 9 January 2003, a listed country: the citizen keeps the nationality, and a naturalised
national of it need not renounce theirs. -/
theorem listed_from_9_january_2003 :
    cell.fire day2003 listedCountry =
      ("listed-country",
        .determined
          { acquiring := .determined .keeps [listed2003]
            naturalising := .determined false [common2003, renounce2003, exempt2003, listed2003]
            fromBirth := .determined true [loss2003, abroad2003] }
          [listed2003, common2003, renounce2003, exempt2003, loss2003, abroad2003]) ∧
    (cell.fire later listedCountry).1 = "listed-country" := by
  and_intros <;> rfl

/-- In every version the answer for a listed country differs from the general answer. -/
theorem listed_differs_from_the_general_answer :
    Same.same (cell.standard opening).2 (cell.fire opening listedCountry).2 = false ∧
    Same.same (cell.standard day1982).2 (cell.fire day1982 listedCountry).2 = false ∧
    Same.same (cell.standard day1991).2 (cell.fire day1991 listedCountry).2 = false ∧
    Same.same (cell.standard day2003).2 (cell.fire day2003 listedCountry).2 = false ∧
    ((cell.standard day1991).2.bind (·.acquiring)).value? = some .loses ∧
    ((cell.fire day1991 listedCountry).2.bind (·.acquiring)).value? = some .keeps := by
  and_intros <;> rfl

/-- A person with two nationalities from birth keeps both in every wording, whatever the other
country. -/
theorem from_birth_keeps_both_in_every_wording :
    ((cell.standard opening).2.bind (·.fromBirth)).value? = some true ∧
    ((cell.standard day1982).2.bind (·.fromBirth)).value? = some true ∧
    ((cell.standard day1991).2.bind (·.fromBirth)).value? = some true ∧
    ((cell.standard later).2.bind (·.fromBirth)).value? = some true ∧
    ((cell.fire opening listedCountry).2.bind (·.fromBirth)).value? = some true ∧
    ((cell.fire later listedCountry).2.bind (·.fromBirth)).value? = some true := by
  and_intros <;> rfl


/-- From 29 December 1978, the classes of the citizen: Spain at war, a citizen under eighteen,
emancipated or not, one who lives in Spain or had not lived outside it for the three years before,
and a man in active military service all keep the nationality. -/
theorem citizens_from_29_december_1978 :
    cell.fire opening wartime =
      ("at-war",
        .determined
          { acquiring := .determined .keeps [war1975]
            naturalising := .determined true [renounce1978]
            fromBirth := .determined true [loss1975, also1975] }
          [war1975]) ∧
    cell.fire opening minorOnly =
      ("under-eighteen",
        .determined
          { acquiring := .determined .keeps [effects1975]
            naturalising := .determined true [renounce1978]
            fromBirth := .determined true [loss1975, also1975] }
          [effects1975]) ∧
    cell.fire opening emancipatedOnly = cell.fire opening minorOnly ∧
    cell.fire opening homeOnly =
      ("under-three-years-abroad",
        .determined
          { acquiring := .determined .keeps [effects1975]
            naturalising := .determined true [renounce1978]
            fromBirth := .determined true [loss1975, also1975] }
          [effects1975]) ∧
    cell.fire opening recentOnly = cell.fire opening homeOnly ∧
    cell.fire opening conscriptOnly =
      ("military-service",
        .determined
          { acquiring := .determined .keeps [effects1975]
            naturalising := .determined true [renounce1978]
            fromBirth := .determined true [loss1975, also1975] }
          [effects1975]) := by
  and_intros <;> rfl

/-- From 29 December 1978, the classes of the country and of the foreign national: a treaty, a
particular link and a child to whom a naturalisation extends each leave a part to a text the
mirror does not hold or to a person. A Spaniard not of origin has no nationality of origin for
article 11.3 of the Constitution to keep. -/
theorem countries_from_29_december_1978 :
    cell.fire opening treatyCountry =
      ("treaty-country",
        .determined
          { acquiring := .undetermined [treatyText]
            naturalising := .undetermined [treatyText]
            fromBirth := .determined true [loss1975, also1975] }
          [concert, incorporated]) ∧
    cell.fire opening linkedCountry =
      ("particular-link",
        .determined
          { acquiring := .undetermined [linkPoint]
            naturalising := .determined true [renounce1978]
            fromBirth := .determined true [loss1975, also1975] }
          [concert, treaties]) ∧
    humanPoints (cell.fire opening linkedCountry).2 = [linkPoint] ∧
    cell.fire opening extendedOnly =
      ("extended-to-children",
        .determined
          { acquiring := .undetermined [abroad, service]
            naturalising := .undetermined [extension]
            fromBirth := .determined true [loss1975, also1975] }
          [extend1978, renounce1978]) ∧
    humanPoints (cell.fire opening extendedOnly).2 = [extension] ∧
    cell.fire opening derivedListed =
      ("not-of-origin",
        .determined
          { acquiring := .undetermined [agreements]
            naturalising := .undetermined [agreements]
            fromBirth := .determined true [loss1975, also1975] }
          [agreed1975, treaties]) ∧
    (cell.fire opening derivedTreaty).1 = "not-of-origin" ∧
    (cell.fire opening derivedTreaty).2.bind (·.acquiring) = .undetermined [treatyText] ∧
    (cell.fire opening derivedLinked).1 = "not-of-origin" ∧
    (cell.fire opening derivedLinked).2.bind (·.acquiring) = .undetermined [abroad, service] := by
  and_intros <;> rfl

/-- On 18 August 1982, the last day of the wording of 1975, the classes it gives still hold; the
next day an emancipated citizen under eighteen, a man in military service and a child to whom a
naturalisation extends get the general answer, and one who emigrated gets their own. -/
theorem classes_around_19_august_1982 :
    (cell.fire eve1982 emancipatedOnly).1 = "under-eighteen" ∧
    (cell.fire day1982 emancipatedOnly).1 = "wording-1982" ∧
    (cell.fire eve1982 conscriptOnly).1 = "military-service" ∧
    (cell.fire day1982 conscriptOnly).1 = "wording-1982" ∧
    (cell.fire eve1982 extendedOnly).1 = "extended-to-children" ∧
    (cell.fire day1982 extendedOnly).1 = "wording-1982" ∧
    (cell.fire eve1982 emigrantOnly).1 = "wording-1975" ∧
    (cell.fire day1982 emigrantOnly).1 = "emigrant" := by
  and_intros <;> rfl

/-- From 19 August 1982, the classes of the citizen: Spain at war, a citizen not emancipated, and
one who lives in Spain or had not lived outside it for three years keep the nationality; one who
acquired the other by reason of emigration keeps it on justifying that before the registry. -/
theorem citizens_from_19_august_1982 :
    cell.fire day1982 wartime =
      ("at-war",
        .determined
          { acquiring := .determined .keeps [war1982]
            naturalising := .determined true [renounce1982, residence1982]
            fromBirth := .determined true [minor1982] }
          [war1982]) ∧
    cell.fire day1982 minorOnly =
      ("not-emancipated",
        .determined
          { acquiring := .determined .keeps [loss1982]
            naturalising := .determined true [renounce1982, residence1982]
            fromBirth := .determined true [minor1982] }
          [loss1982]) ∧
    cell.fire day1982 homeOnly =
      ("under-three-years-abroad",
        .determined
          { acquiring := .determined .keeps [loss1982]
            naturalising := .determined true [renounce1982, residence1982]
            fromBirth := .determined true [minor1982] }
          [loss1982]) ∧
    cell.fire day1982 recentOnly = cell.fire day1982 homeOnly ∧
    cell.fire day1982 emigrantOnly =
      ("emigrant",
        .determined
          { acquiring := .determined .losesUnless [loss1982]
            naturalising := .determined true [renounce1982, residence1982]
            fromBirth := .determined true [minor1982] }
          [loss1982]) ∧
    (cell.fire eve1991 emigrantOnly).1 = "emigrant" := by
  and_intros <;> rfl

/-- From 19 August 1982, the classes of the country: a treaty keeps the nationality of origin, as
article 23 says, and leaves the renunciation to the treaty; a particular link is left to a person;
a Spaniard not of origin gets the general rule for the loss. -/
theorem countries_from_19_august_1982 :
    cell.fire day1982 treatyCountry =
      ("treaty-country",
        .determined
          { acquiring := .determined .keeps [listed1982]
            naturalising := .undetermined [treatyText]
            fromBirth := .determined true [minor1982] }
          [listed1982, concert, incorporated]) ∧
    cell.fire day1982 linkedCountry =
      ("particular-link",
        .determined
          { acquiring := .undetermined [linkPoint]
            naturalising := .determined true [renounce1982, residence1982]
            fromBirth := .determined true [minor1982] }
          [concert, treaties]) ∧
    cell.fire day1982 derivedListed =
      ("not-of-origin",
        .determined
          { acquiring := .undetermined [threeYears, emigration]
            naturalising := .determined true [renounce1982, residence1982]
            fromBirth := .determined true [minor1982] }
          [listed1982, treaties]) ∧
    (cell.fire day1982 derivedTreaty).2.bind (·.acquiring) = .undetermined [treatyText] ∧
    (cell.fire eve1991 treatyCountry).1 = "treaty-country" := by
  and_intros <;> rfl

/-- On 6 January 1991 the wording of 1982 still holds; from 7 January 1991 one who had not lived
outside Spain for three years and one who emigrated get the general answer, and a foreign national
under fourteen and one who uses only a foreign nationality get their own. -/
theorem classes_around_7_january_1991 :
    (cell.fire eve1991 recentOnly).1 = "under-three-years-abroad" ∧
    (cell.fire day1991 recentOnly).1 = "wording-1991" ∧
    (cell.fire day1991 emigrantOnly).1 = "wording-1991" ∧
    (cell.fire eve1991 youngOnly).1 = "wording-1982" ∧
    (cell.fire day1991 youngOnly).1 = "under-fourteen" ∧
    (cell.fire eve1991 exclusiveOnly).1 = "wording-1982" ∧
    (cell.fire day1991 exclusiveOnly).1 = "exclusive-use" := by
  and_intros <;> rfl

/-- From 7 January 1991, the classes of the citizen and of the person with two nationalities from
birth: Spain at war, a citizen not emancipated and one who lives in Spain keep the nationality;
one who uses only the foreign nationality loses the Spanish one. -/
theorem citizens_from_7_january_1991 :
    cell.fire day1991 wartime =
      ("at-war",
        .determined
          { acquiring := .determined .keeps [war1991]
            naturalising := .determined true [common1991, renounce1991]
            fromBirth := .determined true [loss1991] }
          [war1991]) ∧
    cell.fire day1991 minorOnly =
      ("not-emancipated",
        .determined
          { acquiring := .determined .keeps [loss1991]
            naturalising := .determined true [common1991, renounce1991]
            fromBirth := .determined true [loss1991] }
          [loss1991]) ∧
    cell.fire day1991 homeOnly =
      ("living-in-spain",
        .determined
          { acquiring := .determined .keeps [loss1991]
            naturalising := .determined true [common1991, renounce1991]
            fromBirth := .determined true [loss1991] }
          [loss1991]) ∧
    cell.fire day1991 exclusiveOnly =
      ("exclusive-use",
        .determined
          { acquiring := .determined .loses [loss1991, three1991]
            naturalising := .determined true [common1991, renounce1991]
            fromBirth := .determined false [loss1991, three1991] }
          [loss1991, three1991]) ∧
    (cell.fire eve2003 exclusiveOnly).1 = "exclusive-use" := by
  and_intros <;> rfl

/-- From 7 January 1991, the classes of the country and of the foreign national: a treaty leaves
the loss and the renunciation to the treaty, a particular link is left to a person, a Spaniard
not of origin loses the nationality even to a listed country, and a foreign national under
fourteen need not renounce. -/
theorem countries_from_7_january_1991 :
    cell.fire day1991 treatyCountry =
      ("treaty-country",
        .determined
          { acquiring := .undetermined [treatyText]
            naturalising := .undetermined [treatyText]
            fromBirth := .determined true [loss1991] }
          [concert, incorporated]) ∧
    cell.fire day1991 linkedCountry =
      ("particular-link",
        .determined
          { acquiring := .undetermined [linkPoint]
            naturalising := .determined true [common1991, renounce1991]
            fromBirth := .determined true [loss1991] }
          [concert, treaties]) ∧
    cell.fire day1991 derivedListed =
      ("not-of-origin",
        .determined
          { acquiring := .determined .loses [loss1991, three1991]
            naturalising := .determined false [common1991, renounce1991, exempt1991, listed1991]
            fromBirth := .determined true [loss1991] }
          [listed1991, treaties]) ∧
    cell.fire day1991 derivedLinked =
      ("not-of-origin",
        .determined
          { acquiring := .determined .loses [loss1991, three1991]
            naturalising := .determined true [common1991, renounce1991]
            fromBirth := .determined true [loss1991] }
          [listed1991, treaties]) ∧
    cell.fire day1991 youngOnly =
      ("under-fourteen",
        .determined
          { acquiring := .determined .loses [loss1991, three1991]
            naturalising := .determined false [common1991, oath1991, renounce1991]
            fromBirth := .determined true [loss1991] }
          [common1991, oath1991, renounce1991]) := by
  and_intros <;> rfl

/-- On 8 January 2003 the wording of 1991 still holds; from 9 January 2003 one who uses only the
foreign nationality may keep the Spanish one by a declaration, as the general answer has it. -/
theorem classes_around_9_january_2003 :
    (cell.fire eve2003 youngOnly).1 = "under-fourteen" ∧
    (cell.fire day2003 youngOnly).1 = "under-fourteen" ∧
    (cell.fire day2003 exclusiveOnly).1 = "wording-2003" ∧
    ((cell.fire day2003 exclusiveOnly).2.bind (·.fromBirth)).value? = some true := by
  and_intros <;> rfl

/-- From 9 January 2003, the classes of the citizen: Spain at war, a citizen not emancipated and
one who lives in Spain keep the nationality, with no declaration to make. -/
theorem citizens_from_9_january_2003 :
    cell.fire day2003 wartime =
      ("at-war",
        .determined
          { acquiring := .determined .keeps [war2003]
            naturalising := .determined true [common2003, renounce2003]
            fromBirth := .determined true [loss2003, abroad2003] }
          [war2003]) ∧
    cell.fire day2003 minorOnly =
      ("not-emancipated",
        .determined
          { acquiring := .determined .keeps [loss2003]
            naturalising := .determined true [common2003, renounce2003]
            fromBirth := .determined true [loss2003, abroad2003] }
          [loss2003]) ∧
    cell.fire day2003 homeOnly =
      ("living-in-spain",
        .determined
          { acquiring := .determined .keeps [loss2003]
            naturalising := .determined true [common2003, renounce2003]
            fromBirth := .determined true [loss2003, abroad2003] }
          [loss2003]) := by
  and_intros <;> rfl

/-- From 9 January 2003, the classes of the country and of the foreign national, as from 1991,
with a declaration that keeps the nationality for a Spaniard not of origin. -/
theorem countries_from_9_january_2003 :
    cell.fire day2003 treatyCountry =
      ("treaty-country",
        .determined
          { acquiring := .undetermined [treatyText]
            naturalising := .undetermined [treatyText]
            fromBirth := .determined true [loss2003, abroad2003] }
          [concert, incorporated]) ∧
    cell.fire day2003 linkedCountry =
      ("particular-link",
        .determined
          { acquiring := .undetermined [linkPoint]
            naturalising := .determined true [common2003, renounce2003]
            fromBirth := .determined true [loss2003, abroad2003] }
          [concert, treaties]) ∧
    cell.fire day2003 derivedListed =
      ("not-of-origin",
        .determined
          { acquiring := .determined .losesUnless [loss2003, three2003, keep2003]
            naturalising := .determined false [common2003, renounce2003, exempt2003, listed2003]
            fromBirth := .determined true [loss2003, abroad2003] }
          [listed2003, treaties]) ∧
    cell.fire day2003 youngOnly =
      ("under-fourteen",
        .determined
          { acquiring := .determined .losesUnless [loss2003, three2003, keep2003]
            naturalising := .determined false [common2003, oath2003, renounce2003]
            fromBirth := .determined true [loss2003, abroad2003] }
          [common2003, oath2003, renounce2003]) := by
  and_intros <;> rfl

/-- On 30 September 2015 a Sephardic person naturalised still renounces; from 1 October 2015 they
need not. -/
theorem sephardic_from_1_october_2015 :
    (cell.fire eve2015 sephardicOnly).1 = "wording-2003" ∧
    ((cell.fire eve2015 sephardicOnly).2.bind (·.naturalising)).value? = some true ∧
    cell.fire day2015 sephardicOnly =
      ("sephardic",
        .determined
          { acquiring := .determined .losesUnless [loss2003, three2003, keep2003]
            naturalising := .determined false [common2015, renounce2015, exempt2015]
            fromBirth := .determined true [loss2003, abroad2003] }
          [common2015, renounce2015, exempt2015]) ∧
    (cell.fire later sephardicOnly).1 = "sephardic" := by
  and_intros <;> rfl

/-- From 1 October 2015, the other classes, as from 2003, citing the new wording of article 23. -/
theorem classes_from_1_october_2015 :
    cell.fire day2015 listedCountry =
      ("listed-country",
        .determined
          { acquiring := .determined .keeps [listed2003]
            naturalising := .determined false [common2015, renounce2015, exempt2015, listed2003]
            fromBirth := .determined true [loss2003, abroad2003] }
          [listed2003, common2015, renounce2015, exempt2015, loss2003, abroad2003]) ∧
    cell.fire day2015 wartime =
      ("at-war",
        .determined
          { acquiring := .determined .keeps [war2003]
            naturalising := .determined true [common2015, renounce2015]
            fromBirth := .determined true [loss2003, abroad2003] }
          [war2003]) ∧
    (cell.fire day2015 minorOnly).1 = "not-emancipated" ∧
    (cell.fire day2015 homeOnly).1 = "living-in-spain" ∧
    cell.fire day2015 derivedListed =
      ("not-of-origin",
        .determined
          { acquiring := .determined .losesUnless [loss2003, three2003, keep2003]
            naturalising := .determined false [common2015, renounce2015, exempt2015, listed2003]
            fromBirth := .determined true [loss2003, abroad2003] }
          [listed2003, treaties]) ∧
    (cell.fire day2015 treatyCountry).1 = "treaty-country" ∧
    (cell.fire day2015 treatyCountry).2.bind (·.naturalising) = .undetermined [treatyText] ∧
    (cell.fire day2015 linkedCountry).1 = "particular-link" ∧
    cell.fire day2015 youngOnly =
      ("under-fourteen",
        .determined
          { acquiring := .determined .losesUnless [loss2003, three2003, keep2003]
            naturalising := .determined false [common2015, oath2015, renounce2015]
            fromBirth := .determined true [loss2003, abroad2003] }
          [common2015, oath2015, renounce2015]) := by
  and_intros <;> rfl

/-- Classes to which no wording gives a different answer get the general branch: a Spaniard not
of origin whose other country is in no class, in every version; an emancipated citizen under
eighteen and a man in military service from 1982; a foreign national under fourteen before 1991;
one who uses only a foreign nationality before 1991 and from 2003. -/
theorem classes_with_the_general_answer :
    (cell.fire opening derivedOnly).1 = "wording-1975" ∧
    (cell.fire day1982 derivedOnly).1 = "wording-1982" ∧
    (cell.fire day1991 derivedOnly).1 = "wording-1991" ∧
    (cell.fire day2003 derivedOnly).1 = "wording-2003" ∧
    (cell.fire later derivedOnly).1 = "wording-2015" ∧
    (cell.fire later emancipatedOnly).1 = "wording-2015" ∧
    (cell.fire later conscriptOnly).1 = "wording-2015" ∧
    (cell.fire later recentOnly).1 = "wording-2015" ∧
    (cell.fire later emigrantOnly).1 = "wording-2015" ∧
    (cell.fire later extendedOnly).1 = "wording-2015" ∧
    (cell.fire opening youngOnly).1 = "wording-1975" ∧
    (cell.fire opening sephardicOnly).1 = "wording-1975" ∧
    (cell.fire opening exclusiveOnly).1 = "wording-1975" ∧
    (cell.fire later exclusiveOnly).1 = "wording-2015" ∧
    Same.same (cell.fire later exclusiveOnly).2 (cell.standard later).2 = true := by
  and_intros <;> rfl

/-- One person in two classes: the first class of the version's list names the branch, and the
answer holds for both. Spain at war keeps the nationality even to a listed country, and a child
of a listed country's national to whom a naturalisation extends waits for both the agreement and
a person. A listed country with a treaty keeps the nationality in 1982 and leaves the
renunciation to the treaty. -/
theorem two_classes_at_once :
    cell.fire opening wartimeListed =
      ("at-war",
        .determined
          { acquiring := .determined .keeps [war1975]
            naturalising := .undetermined [agreements]
            fromBirth := .determined true [loss1975, also1975] }
          [war1975]) ∧
    cell.fire opening listedExtended =
      ("listed-country",
        .determined
          { acquiring := .undetermined [agreements, constitution]
            naturalising := .undetermined [agreements, extension]
            fromBirth := .determined true [loss1975, also1975] }
          [agreed1975, correlative1975, renounce1978, treaties]) ∧
    cell.fire day1982 listedTreaty =
      ("listed-country",
        .determined
          { acquiring := .determined .keeps [listed1982]
            naturalising := .undetermined [treatyText]
            fromBirth := .determined true [minor1982] }
          [listed1982, renounce1982, residence1982, minor1982]) ∧
    cell.fire day1991 minorListed =
      ("not-emancipated",
        .determined
          { acquiring := .determined .keeps [loss1991]
            naturalising := .determined false [common1991, renounce1991, exempt1991, listed1991]
            fromBirth := .determined true [loss1991] }
          [loss1991]) ∧
    (cell.fire day1991 derivedTreaty).1 = "not-of-origin" ∧
    (cell.fire day1991 derivedTreaty).2.bind (·.acquiring) = .undetermined [treatyText] := by
  and_intros <;> rfl

/-- More persons in two classes. From 1991, Spain at war keeps the Spanish nationality of one who
uses only a foreign one; a treaty leaves that loss to the treaty; a foreign national under
fourteen of a treaty country need not renounce, whatever the treaty says. From 2015, a Sephardic
person under fourteen and a Sephardic national of a listed country need not renounce either. -/
theorem more_classes_at_once :
    cell.fire day1991 wartimeExclusive =
      ("at-war",
        .determined
          { acquiring := .determined .keeps [war1991]
            naturalising := .determined true [common1991, renounce1991]
            fromBirth := .determined true [loss1991, war1991] }
          [war1991]) ∧
    cell.fire day1991 treatyExclusive =
      ("treaty-country",
        .determined
          { acquiring := .undetermined [treatyText]
            naturalising := .undetermined [treatyText]
            fromBirth := .undetermined [treatyText] }
          [concert, incorporated]) ∧
    (cell.fire day1991 treatyYoung).1 = "treaty-country" ∧
    (cell.fire day1991 treatyYoung).2.bind (·.naturalising) =
      .determined false [common1991, oath1991, renounce1991] ∧
    (cell.fire day2015 youngSephardic).1 = "under-fourteen" ∧
    (cell.fire day2015 youngSephardic).2.bind (·.naturalising) =
      .determined false [common2015, oath2015, renounce2015] ∧
    (cell.fire day2015 listedSephardic).1 = "listed-country" ∧
    (cell.fire day2015 listedSephardic).2.bind (·.naturalising) =
      .determined false [common2015, renounce2015, exempt2015, listed2003] := by
  and_intros <;> rfl

/-- Two persons of one question in classes: each part follows its own person's class. A citizen
under eighteen keeps the nationality while a Sephardic person naturalised need not renounce, and
a citizen living in Spain keeps it while one who uses only a foreign nationality loses it. -/
theorem classes_of_two_persons :
    cell.fire day2015 minorSephardic =
      ("not-emancipated",
        .determined
          { acquiring := .determined .keeps [loss2003]
            naturalising := .determined false [common2015, renounce2015, exempt2015]
            fromBirth := .determined true [loss2003, abroad2003] }
          [loss2003]) ∧
    cell.fire day1991 homeExclusive =
      ("living-in-spain",
        .determined
          { acquiring := .determined .keeps [loss1991]
            naturalising := .determined true [common1991, renounce1991]
            fromBirth := .determined false [loss1991, three1991] }
          [loss1991]) := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicCitizenshipDual
