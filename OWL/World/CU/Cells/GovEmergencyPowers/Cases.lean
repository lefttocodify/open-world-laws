import OWL.World.CU.Cells.GovEmergencyPowers.Encoding

/-!
# Cuba's emergency powers: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovEmergencyPowers

open OWL OWL.Topics.Gov.EmergencyPowers.V1

/-- The first day of the Ley No. 75. -/
def firstDay : Date := { year := 1995, month := 2, day := 24 }

/-- The day before the Constitution of 2019 came into force. -/
def lastBefore2019 : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def firstOf2019 : Date := { year := 2019, month := 4, day := 10 }

/-- The day before the Ley No. 131/2019 came into force. -/
def lastBefore131 : Date := { year := 2020, month := 1, day := 15 }

/-- The first day of the Ley No. 131/2019. -/
def firstOf131 : Date := { year := 2020, month := 1, day := 16 }

/-- The day before the Ley No. 136/2020 came into force. -/
def lastBefore136 : Date := { year := 2020, month := 12, day := 23 }

/-- The first day of the Ley No. 136/2020. -/
def firstOf136 : Date := { year := 2020, month := 12, day := 24 }

/-- The day before the Directiva 1/2022 came into force. -/
def lastBeforeDirective : Date := { year := 2023, month := 1, day := 18 }

/-- The first day of the Directiva 1/2022. -/
def firstOfDirective : Date := { year := 2023, month := 1, day := 19 }

/-- The day before the Ley No. 178/2025 came into force. -/
def lastBefore178 : Date := { year := 2026, month := 1, day := 27 }

/-- The first day of the Ley No. 178/2025. -/
def firstOf178 : Date := { year := 2026, month := 1, day := 28 }

/-- The day before the Leyes No. 171/2024 and 173/2024 came into force. -/
def lastBefore173 : Date := { year := 2026, month := 10, day := 31 }

/-- The first day of the Leyes No. 171/2024 and 173/2024. -/
def firstOf173 : Date := { year := 2026, month := 11, day := 1 }

/-- A day after every text the cell cites. -/
def today : Date := { year := 2026, month := 12, day := 24 }

/-- A general mobilisation, for an adult Cuban citizen. -/
def mobilised : Local :=
  { situation := .mobilisation, child := false, foreigner := false }

/-- A disaster situation, for an adult Cuban citizen. -/
def relief : Local :=
  { situation := .disaster, child := false, foreigner := false }

/-- A state of emergency, for a Cuban citizen under eighteen. -/
def minor : Local :=
  { situation := .emergency, child := true, foreigner := false }

/-- A state of emergency, for an adult foreigner. -/
def alien : Local :=
  { situation := .emergency, child := false, foreigner := true }

/-- A state of emergency, for a foreigner under eighteen. -/
def alienMinor : Local :=
  { situation := .emergency, child := true, foreigner := true }

/-- A general mobilisation, for a Cuban citizen under eighteen. -/
def mobilisedMinor : Local :=
  { situation := .mobilisation, child := true, foreigner := false }

/-- A general mobilisation, for an adult foreigner. -/
def mobilisedAlien : Local :=
  { situation := .mobilisation, child := false, foreigner := true }

/-- A general mobilisation, for a foreigner under eighteen. -/
def mobilisedBoth : Local :=
  { situation := .mobilisation, child := true, foreigner := true }

/-- A disaster situation, for a Cuban citizen under eighteen. -/
def reliefMinor : Local :=
  { situation := .disaster, child := true, foreigner := false }

/-- A disaster situation, for an adult foreigner. -/
def reliefAlien : Local :=
  { situation := .disaster, child := false, foreigner := true }

/-- A disaster situation, for a foreigner under eighteen. -/
def reliefBoth : Local :=
  { situation := .disaster, child := true, foreigner := true }

/-- The day before the Ley No. 75 came into force is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1995, month := 2, day := 23 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1995, month := 2, day := 23 }).2 = true := by
  and_intros <;> rfl

/-- On the first day of the Ley No. 75, the President of the Consejo de Estado, who is the head of
state by the Constitution of 1976, declares the state of emergency and extends it, with no longest
time and no limit on extensions. -/
theorem council_president_declares_from_the_first_day :
    (cell.standard firstDay).1 = "state-of-emergency" ∧
    ((cell.standard firstDay).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [l21, e67, e74]) ∧
    ((cell.standard firstDay).2.value?.map (·.lasts)) = some (.noRule searches1995 [l21]) ∧
    ((cell.standard firstDay).2.value?.map (·.renew)) =
      some (.determined [.decision .headOfState] [l23, e74]) ∧
    ((cell.standard firstDay).2.value?.map (·.longest)) = some (.determined none [l23]) := by
  and_intros <;> rfl

/-- The day before the Constitution of 2019, the same holds. -/
theorem council_president_declares_until_2019 :
    (cell.standard lastBefore2019).1 = "state-of-emergency" ∧
    ((cell.standard lastBefore2019).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [l21, e67, e74]) ∧
    ((cell.standard lastBefore2019).2.value?.map (·.lasts)) =
      some (.noRule searches1995 [l21]) ∧
    ((cell.standard lastBefore2019).2.value?.map (·.renew)) =
      some (.determined [.decision .headOfState] [l23, e74]) ∧
    ((cell.standard lastBefore2019).2.value?.map (·.longest)) = some (.determined none [l23]) := by
  and_intros <;> rfl

/-- Until the Constitution of 2019 only the rights that article 10 of the Ley No. 75 lists may be
regulated differently, and nothing in the standard answer is left open. -/
theorem six_headings_of_rights_until_2019 :
    ((cell.standard firstDay).2.value?.map (·.rights)) =
      some (.determined
        (.only [.other "derecho al trabajo", .expression, .assembly, .association, .home,
          .privacy, .liberty]) [l10]) ∧
    ((cell.standard lastBefore2019).2.value?.map (·.rights)) =
      some (.determined
        (.only [.other "derecho al trabajo", .expression, .assembly, .association, .home,
          .privacy, .liberty]) [l10]) ∧
    isPartial (cell.standard lastBefore2019).2 = false := by
  and_intros <;> rfl

/-- Until the Constitution of 2019 the Consejo de Estado, and not its President, decrees a general
mobilisation, by the majority of its members. No text sets its length or speaks of an extension, and
the rights are the same. -/
theorem council_of_state_decrees_a_mobilisation_until_2019 :
    (cell.fire firstDay mobilised).1 = "general-mobilisation" ∧
    (cell.fire lastBefore2019 mobilised).1 = "general-mobilisation" ∧
    ((cell.fire firstDay mobilised).2.value?.map (·.declare)) =
      some (.determined [.vote (.other "Consejo de Estado") [halfOfMembers]] [l18, e90, e91]) ∧
    ((cell.fire lastBefore2019 mobilised).2.value?.map (·.declare)) =
      some (.determined [.vote (.other "Consejo de Estado") [halfOfMembers]] [l18, e90, e91]) ∧
    ((cell.fire lastBefore2019 mobilised).2.value?.map (·.lasts)) =
      some (.noRule searches1995 [l18, l19]) ∧
    ((cell.fire lastBefore2019 mobilised).2.value?.map (·.renew)) =
      some (.noRule searches1995 [l18, l19]) ∧
    ((cell.fire lastBefore2019 mobilised).2.value?.map (·.longest)) =
      some (.noRule searches1995 [l18, l19]) ∧
    ((cell.fire lastBefore2019 mobilised).2.value?.map (·.rights)) =
      some (.determined
        (.only [.other "derecho al trabajo", .expression, .assembly, .association, .home,
          .privacy, .liberty]) [l10]) := by
  and_intros <;> rfl

/-- Before the Constitution of 2019 a disaster is a ground for the state of emergency, and has the
general answer. -/
theorem no_disaster_situation_until_2019 :
    (cell.fire lastBefore2019 relief).1 = "state-of-emergency" ∧
    (cell.fire lastBefore2019 relief).2 = (cell.standard lastBefore2019).2 := by
  and_intros <;> rfl

/-- From the first day of the Constitution of 2019 the President of the Republic declares the
state of emergency. Who extends it is left to a person, and the extensions still have no limit. -/
theorem president_declares_from_the_constitution :
    (cell.standard firstOf2019).1 = "state-of-emergency" ∧
    ((cell.standard firstOf2019).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125]) ∧
    ((cell.standard firstOf2019).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l21]) ∧
    ((cell.standard firstOf2019).2.value?.map (·.renew)) = some (.undetermined [extender]) ∧
    ((cell.standard firstOf2019).2.value?.map (·.longest)) = some (.determined none [l23]) ∧
    ((cell.standard firstOf2019).2.value?.map (·.rights)) = some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- The day before the Ley No. 131/2019 the answer rests on the Constitution and the Ley No. 75.
-/
theorem same_answer_until_law_131 :
    (cell.standard lastBefore131).1 = "state-of-emergency" ∧
    ((cell.standard lastBefore131).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125]) ∧
    ((cell.standard lastBefore131).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l21]) ∧
    ((cell.standard lastBefore131).2.value?.map (·.renew)) = some (.undetermined [extender]) ∧
    ((cell.standard lastBefore131).2.value?.map (·.longest)) = some (.determined none [l23]) ∧
    ((cell.standard lastBefore131).2.value?.map (·.rights)) = some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- From the Ley No. 131/2019 the answer is the same, with its article 235. -/
theorem law_131_adds_the_report :
    (cell.standard firstOf131).1 = "state-of-emergency" ∧
    ((cell.standard firstOf131).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235]) ∧
    ((cell.standard firstOf131).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l21]) ∧
    ((cell.standard firstOf131).2.value?.map (·.renew)) = some (.undetermined [extender]) ∧
    ((cell.standard firstOf131).2.value?.map (·.longest)) = some (.determined none [l23]) ∧
    ((cell.standard firstOf131).2.value?.map (·.rights)) = some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- The day before the Ley No. 136/2020 the extensions still have no limit. -/
theorem same_answer_until_law_136 :
    (cell.standard lastBefore136).1 = "state-of-emergency" ∧
    ((cell.standard lastBefore136).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235]) ∧
    ((cell.standard lastBefore136).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l21]) ∧
    ((cell.standard lastBefore136).2.value?.map (·.renew)) = some (.undetermined [extender]) ∧
    ((cell.standard lastBefore136).2.value?.map (·.longest)) = some (.determined none [l23]) ∧
    ((cell.standard lastBefore136).2.value?.map (·.rights)) = some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- From the Ley No. 136/2020 an extension follows "la Ley Especial", so its limit is left to a
person too. -/
theorem law_136_leaves_the_extension_to_a_special_law :
    (cell.standard firstOf136).1 = "state-of-emergency" ∧
    ((cell.standard firstOf136).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, p61]) ∧
    ((cell.standard firstOf136).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l21, p61time]) ∧
    ((cell.standard firstOf136).2.value?.map (·.renew)) =
      some (.undetermined [extender, special]) ∧
    ((cell.standard firstOf136).2.value?.map (·.longest)) = some (.undetermined [special]) ∧
    ((cell.standard firstOf136).2.value?.map (·.rights)) = some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- The day before the Ley No. 178/2025 the answer is the same. -/
theorem same_answer_until_law_178 :
    (cell.standard lastBefore178).1 = "state-of-emergency" ∧
    ((cell.standard lastBefore178).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, p61]) ∧
    ((cell.standard lastBefore178).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l21, p61time]) ∧
    ((cell.standard lastBefore178).2.value?.map (·.renew)) =
      some (.undetermined [extender, special]) ∧
    ((cell.standard lastBefore178).2.value?.map (·.longest)) = some (.undetermined [special]) ∧
    ((cell.standard lastBefore178).2.value?.map (·.rights)) = some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- The Ley No. 178/2025 changes nothing for an adult. -/
theorem general_answer_from_law_178 :
    (cell.standard firstOf178).1 = "state-of-emergency" ∧
    ((cell.standard firstOf178).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, p61]) ∧
    ((cell.standard firstOf178).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l21, p61time]) ∧
    ((cell.standard firstOf178).2.value?.map (·.renew)) =
      some (.undetermined [extender, special]) ∧
    ((cell.standard firstOf178).2.value?.map (·.longest)) = some (.undetermined [special]) ∧
    ((cell.standard firstOf178).2.value?.map (·.rights)) = some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- The day before the Ley No. 171/2024 the entry of citizens is no point of its own. -/
theorem general_answer_until_law_171 :
    (cell.standard lastBefore173).1 = "state-of-emergency" ∧
    ((cell.standard lastBefore173).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, p61]) ∧
    ((cell.standard lastBefore173).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l21, p61time]) ∧
    ((cell.standard lastBefore173).2.value?.map (·.renew)) =
      some (.undetermined [extender, special]) ∧
    ((cell.standard lastBefore173).2.value?.map (·.longest)) = some (.undetermined [special]) ∧
    ((cell.standard lastBefore173).2.value?.map (·.rights)) = some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- From the Ley No. 171/2024 the entry of Cuban citizens is a point of its own. -/
theorem entry_of_citizens_from_law_171 :
    (cell.standard firstOf173).1 = "state-of-emergency" ∧
    ((cell.standard firstOf173).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, p61]) ∧
    ((cell.standard firstOf173).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l21, p61time]) ∧
    ((cell.standard firstOf173).2.value?.map (·.renew)) =
      some (.undetermined [extender, special]) ∧
    ((cell.standard firstOf173).2.value?.map (·.longest)) = some (.undetermined [special]) ∧
    ((cell.standard firstOf173).2.value?.map (·.rights)) =
      some (.undetermined [movement, entry]) := by
  and_intros <;> rfl

/-- Today the President of the Republic declares the state of emergency, no text sets its longest
time, and the rest is left to a person. -/
theorem answer_today :
    (cell.standard today).1 = "state-of-emergency" ∧
    ((cell.standard today).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, p61]) ∧
    ((cell.standard today).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l21, p61time]) ∧
    ((cell.standard today).2.value?.map (·.renew)) = some (.undetermined [extender, special]) ∧
    ((cell.standard today).2.value?.map (·.longest)) = some (.undetermined [special]) ∧
    ((cell.standard today).2.value?.map (·.rights)) = some (.undetermined [movement, entry]) := by
  and_intros <;> rfl

/-- The President of the Republic decrees a general mobilisation, and no text sets its length or
speaks of an extension. -/
theorem mobilisation_on_the_first_day_of_2019 :
    (cell.fire firstOf2019 mobilised).1 = "general-mobilisation" ∧
    ((cell.fire firstOf2019 mobilised).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125]) ∧
    ((cell.fire firstOf2019 mobilised).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l19]) ∧
    ((cell.fire firstOf2019 mobilised).2.value?.map (·.renew)) =
      some (.noRule searches2019 [c222, l19]) ∧
    ((cell.fire firstOf2019 mobilised).2.value?.map (·.longest)) =
      some (.noRule searches2019 [c222, l19]) ∧
    ((cell.fire firstOf2019 mobilised).2.value?.map (·.rights)) =
      some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- The President of the Republic decrees a general mobilisation, and no text sets its length or
speaks of an extension. -/
theorem mobilisation_on_the_day_before_law_131 :
    (cell.fire lastBefore131 mobilised).1 = "general-mobilisation" ∧
    ((cell.fire lastBefore131 mobilised).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125]) ∧
    ((cell.fire lastBefore131 mobilised).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l19]) ∧
    ((cell.fire lastBefore131 mobilised).2.value?.map (·.renew)) =
      some (.noRule searches2019 [c222, l19]) ∧
    ((cell.fire lastBefore131 mobilised).2.value?.map (·.longest)) =
      some (.noRule searches2019 [c222, l19]) ∧
    ((cell.fire lastBefore131 mobilised).2.value?.map (·.rights)) =
      some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- The President of the Republic decrees a general mobilisation, and no text sets its length or
speaks of an extension. -/
theorem mobilisation_on_the_first_day_of_law_131 :
    (cell.fire firstOf131 mobilised).1 = "general-mobilisation" ∧
    ((cell.fire firstOf131 mobilised).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235]) ∧
    ((cell.fire firstOf131 mobilised).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l19]) ∧
    ((cell.fire firstOf131 mobilised).2.value?.map (·.renew)) =
      some (.noRule searches2019 [c222, l19]) ∧
    ((cell.fire firstOf131 mobilised).2.value?.map (·.longest)) =
      some (.noRule searches2019 [c222, l19]) ∧
    ((cell.fire firstOf131 mobilised).2.value?.map (·.rights)) =
      some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- The President of the Republic decrees a general mobilisation, and no text sets its length or
speaks of an extension. -/
theorem mobilisation_on_the_day_before_law_136 :
    (cell.fire lastBefore136 mobilised).1 = "general-mobilisation" ∧
    ((cell.fire lastBefore136 mobilised).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235]) ∧
    ((cell.fire lastBefore136 mobilised).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l19]) ∧
    ((cell.fire lastBefore136 mobilised).2.value?.map (·.renew)) =
      some (.noRule searches2019 [c222, l19]) ∧
    ((cell.fire lastBefore136 mobilised).2.value?.map (·.longest)) =
      some (.noRule searches2019 [c222, l19]) ∧
    ((cell.fire lastBefore136 mobilised).2.value?.map (·.rights)) =
      some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- From the Ley No. 136/2020 the extension of a general mobilisation follows "la Ley Especial" as
well. -/
theorem mobilisation_on_the_first_day_of_law_136 :
    (cell.fire firstOf136 mobilised).1 = "general-mobilisation" ∧
    ((cell.fire firstOf136 mobilised).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, p61]) ∧
    ((cell.fire firstOf136 mobilised).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l19, p61time]) ∧
    ((cell.fire firstOf136 mobilised).2.value?.map (·.renew)) =
      some (.undetermined [special]) ∧
    ((cell.fire firstOf136 mobilised).2.value?.map (·.longest)) =
      some (.undetermined [special]) ∧
    ((cell.fire firstOf136 mobilised).2.value?.map (·.rights)) =
      some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- From the Ley No. 136/2020 the extension of a general mobilisation follows "la Ley Especial" as
well. -/
theorem mobilisation_on_the_day_before_law_178 :
    (cell.fire lastBefore178 mobilised).1 = "general-mobilisation" ∧
    ((cell.fire lastBefore178 mobilised).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, p61]) ∧
    ((cell.fire lastBefore178 mobilised).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l19, p61time]) ∧
    ((cell.fire lastBefore178 mobilised).2.value?.map (·.renew)) =
      some (.undetermined [special]) ∧
    ((cell.fire lastBefore178 mobilised).2.value?.map (·.longest)) =
      some (.undetermined [special]) ∧
    ((cell.fire lastBefore178 mobilised).2.value?.map (·.rights)) =
      some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- From the Ley No. 136/2020 the extension of a general mobilisation follows "la Ley Especial" as
well. -/
theorem mobilisation_on_the_first_day_of_law_178 :
    (cell.fire firstOf178 mobilised).1 = "general-mobilisation" ∧
    ((cell.fire firstOf178 mobilised).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, p61]) ∧
    ((cell.fire firstOf178 mobilised).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l19, p61time]) ∧
    ((cell.fire firstOf178 mobilised).2.value?.map (·.renew)) =
      some (.undetermined [special]) ∧
    ((cell.fire firstOf178 mobilised).2.value?.map (·.longest)) =
      some (.undetermined [special]) ∧
    ((cell.fire firstOf178 mobilised).2.value?.map (·.rights)) =
      some (.undetermined [movement]) := by
  and_intros <;> rfl

/-- From the Ley No. 136/2020 the extension of a general mobilisation follows "la Ley Especial" as
well. -/
theorem mobilisation_on_a_day_in_december_2026 :
    (cell.fire today mobilised).1 = "general-mobilisation" ∧
    ((cell.fire today mobilised).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, p61]) ∧
    ((cell.fire today mobilised).2.value?.map (·.lasts)) =
      some (.noRule searches2019 [c222, l19, p61time]) ∧
    ((cell.fire today mobilised).2.value?.map (·.renew)) = some (.undetermined [special]) ∧
    ((cell.fire today mobilised).2.value?.map (·.longest)) = some (.undetermined [special]) ∧
    ((cell.fire today mobilised).2.value?.map (·.rights)) =
      some (.undetermined [movement, entry]) := by
  and_intros <;> rfl

/-- The President of the Republic declares a disaster situation. Its length, its extension and its
rights wait for a law that the text mirror does not hold. -/
theorem disaster_on_the_first_day_of_2019 :
    (cell.fire firstOf2019 relief).1 = "disaster-situation" ∧
    ((cell.fire firstOf2019 relief).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, c223]) ∧
    ((cell.fire firstOf2019 relief).2.value?.map (·.lasts)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire firstOf2019 relief).2.value?.map (·.renew)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire firstOf2019 relief).2.value?.map (·.longest)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire firstOf2019 relief).2.value?.map (·.rights)) =
      some (.undetermined [disasterRights]) := by
  and_intros <;> rfl

/-- The President of the Republic declares a disaster situation. Its length, its extension and its
rights wait for a law that the text mirror does not hold. -/
theorem disaster_on_the_day_before_law_131 :
    (cell.fire lastBefore131 relief).1 = "disaster-situation" ∧
    ((cell.fire lastBefore131 relief).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, c223]) ∧
    ((cell.fire lastBefore131 relief).2.value?.map (·.lasts)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire lastBefore131 relief).2.value?.map (·.renew)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire lastBefore131 relief).2.value?.map (·.longest)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire lastBefore131 relief).2.value?.map (·.rights)) =
      some (.undetermined [disasterRights]) := by
  and_intros <;> rfl

/-- The President of the Republic declares a disaster situation. Its length, its extension and its
rights wait for a law that the text mirror does not hold. -/
theorem disaster_on_the_first_day_of_law_131 :
    (cell.fire firstOf131 relief).1 = "disaster-situation" ∧
    ((cell.fire firstOf131 relief).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, c223]) ∧
    ((cell.fire firstOf131 relief).2.value?.map (·.lasts)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire firstOf131 relief).2.value?.map (·.renew)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire firstOf131 relief).2.value?.map (·.longest)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire firstOf131 relief).2.value?.map (·.rights)) =
      some (.undetermined [disasterRights]) := by
  and_intros <;> rfl

/-- The President of the Republic declares a disaster situation. Its length, its extension and its
rights wait for a law that the text mirror does not hold. -/
theorem disaster_on_the_first_day_of_law_136 :
    (cell.fire firstOf136 relief).1 = "disaster-situation" ∧
    ((cell.fire firstOf136 relief).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, p61, c223]) ∧
    ((cell.fire firstOf136 relief).2.value?.map (·.lasts)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire firstOf136 relief).2.value?.map (·.renew)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire firstOf136 relief).2.value?.map (·.longest)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire firstOf136 relief).2.value?.map (·.rights)) =
      some (.undetermined [disasterRights]) := by
  and_intros <;> rfl

/-- The President of the Republic declares a disaster situation. Its length, its extension and its
rights wait for a law that the text mirror does not hold. -/
theorem disaster_on_the_day_before_the_directive :
    (cell.fire lastBeforeDirective relief).1 = "disaster-situation" ∧
    ((cell.fire lastBeforeDirective relief).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, p61, c223]) ∧
    ((cell.fire lastBeforeDirective relief).2.value?.map (·.lasts)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire lastBeforeDirective relief).2.value?.map (·.renew)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire lastBeforeDirective relief).2.value?.map (·.longest)) =
      some (.undetermined [disasterTime]) ∧
    ((cell.fire lastBeforeDirective relief).2.value?.map (·.rights)) =
      some (.undetermined [disasterRights]) := by
  and_intros <;> rfl

/-- From the Directiva 1/2022 a person has to say whether it stands for the law on disasters, so
whether a proposal is needed, and the rest waits for that point and for the texts not held. -/
theorem disaster_on_the_first_day_of_the_directive :
    (cell.fire firstOfDirective relief).1 = "disaster-situation" ∧
    ((cell.fire firstOfDirective relief).2.value?.map (·.declare)) =
      some (.undetermined [proposal]) ∧
    ((cell.fire firstOfDirective relief).2.value?.map (·.lasts)) =
      some (.undetermined [directiveTime, disasterTime2023]) ∧
    ((cell.fire firstOfDirective relief).2.value?.map (·.renew)) =
      some (.undetermined [directiveTime, disasterTime2023]) ∧
    ((cell.fire firstOfDirective relief).2.value?.map (·.longest)) =
      some (.undetermined [directiveTime, disasterTime2023]) ∧
    ((cell.fire firstOfDirective relief).2.value?.map (·.rights)) =
      some (.undetermined [directiveRights, disasterRights2023]) := by
  and_intros <;> rfl

/-- The Directiva 1/2022 changes nothing for a state of emergency or a general mobilisation. -/
theorem the_directive_is_on_disasters_alone :
    (cell.standard firstOfDirective).1 = "state-of-emergency" ∧
    ((cell.standard firstOfDirective).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, p61]) ∧
    (cell.standard firstOfDirective).2 = (cell.standard lastBeforeDirective).2 ∧
    (cell.fire firstOfDirective mobilised).1 = "general-mobilisation" ∧
    ((cell.fire firstOfDirective mobilised).2.value?.map (·.declare)) =
      some (.determined [.decision .headOfState] [c128, c125, n235, p61]) ∧
    (cell.fire firstOfDirective mobilised).2 = (cell.fire lastBeforeDirective mobilised).2 := by
  and_intros <;> rfl

/-- The same from the Ley No. 178/2025, for an adult. -/
theorem disaster_on_the_first_day_of_law_178 :
    (cell.fire firstOf178 relief).1 = "disaster-situation" ∧
    ((cell.fire firstOf178 relief).2.value?.map (·.declare)) =
      some (.undetermined [proposal]) ∧
    ((cell.fire firstOf178 relief).2.value?.map (·.lasts)) =
      some (.undetermined [directiveTime, disasterTime2023]) ∧
    ((cell.fire firstOf178 relief).2.value?.map (·.renew)) =
      some (.undetermined [directiveTime, disasterTime2023]) ∧
    ((cell.fire firstOf178 relief).2.value?.map (·.longest)) =
      some (.undetermined [directiveTime, disasterTime2023]) ∧
    ((cell.fire firstOf178 relief).2.value?.map (·.rights)) =
      some (.undetermined [directiveRights, disasterRights2023]) := by
  and_intros <;> rfl

/-- The same in December 2026. -/
theorem disaster_on_a_day_in_december_2026 :
    (cell.fire today relief).1 = "disaster-situation" ∧
    ((cell.fire today relief).2.value?.map (·.declare)) =
      some (.undetermined [proposal]) ∧
    ((cell.fire today relief).2.value?.map (·.lasts)) =
      some (.undetermined [directiveTime, disasterTime2023]) ∧
    ((cell.fire today relief).2.value?.map (·.renew)) =
      some (.undetermined [directiveTime, disasterTime2023]) ∧
    ((cell.fire today relief).2.value?.map (·.longest)) =
      some (.undetermined [directiveTime, disasterTime2023]) ∧
    ((cell.fire today relief).2.value?.map (·.rights)) =
      some (.undetermined [directiveRights, disasterRights2023]) := by
  and_intros <;> rfl

/-- The Ley No. 178/2025 leaves what an emergency may do to the rights of a person under eighteen
to a person to decide, from its first day. The day before, the general branch answers. -/
theorem children_from_law_178 :
    (cell.fire lastBefore178 minor).1 = "state-of-emergency" ∧
    (cell.fire firstOf178 minor).1 = "child" ∧
    ((cell.fire firstOf178 minor).2.value?.map (·.rights)) =
      some (.undetermined [movement, children]) ∧
    ((cell.fire lastBefore173 minor).2.value?.map (·.rights)) =
      some (.undetermined [movement, children]) ∧
    ((cell.fire firstOf173 minor).2.value?.map (·.rights)) =
      some (.undetermined [movement, entry, children]) ∧
    (cell.fire today minor).1 = "child" := by
  and_intros <;> rfl

/-- For a person under eighteen the other parts are as for anyone. -/
theorem children_change_only_the_rights :
    ((cell.fire today minor).2.value?.map (·.declare)) =
      ((cell.standard today).2.value?.map (·.declare)) ∧
    ((cell.fire today minor).2.value?.map (·.lasts)) =
      ((cell.standard today).2.value?.map (·.lasts)) ∧
    ((cell.fire today minor).2.value?.map (·.renew)) =
      ((cell.standard today).2.value?.map (·.renew)) ∧
    ((cell.fire today minor).2.value?.map (·.longest)) =
      ((cell.standard today).2.value?.map (·.longest)) := by
  and_intros <;> rfl

/-- The Ley No. 173/2024 leaves which rights of a foreigner an emergency may restrict to a person
to decide, from its first day. The day before, the general branch answers. -/
theorem foreigners_from_law_173 :
    (cell.fire lastBefore173 alien).1 = "state-of-emergency" ∧
    (cell.fire firstOf173 alien).1 = "foreigner" ∧
    ((cell.fire firstOf173 alien).2.value?.map (·.rights)) =
      some (.undetermined [movement, foreigners]) ∧
    (cell.fire today alien).1 = "foreigner" := by
  and_intros <;> rfl

/-- For a foreigner the other parts are as for anyone. -/
theorem foreigners_change_only_the_rights :
    ((cell.fire today alien).2.value?.map (·.declare)) =
      ((cell.standard today).2.value?.map (·.declare)) ∧
    ((cell.fire today alien).2.value?.map (·.lasts)) =
      ((cell.standard today).2.value?.map (·.lasts)) ∧
    ((cell.fire today alien).2.value?.map (·.renew)) =
      ((cell.standard today).2.value?.map (·.renew)) ∧
    ((cell.fire today alien).2.value?.map (·.longest)) =
      ((cell.standard today).2.value?.map (·.longest)) := by
  and_intros <;> rfl

/-- A foreigner under eighteen falls in the branch for children, which keeps both points open. -/
theorem foreign_child_has_both_points :
    (cell.fire lastBefore173 alienMinor).1 = "child" ∧
    (cell.fire today alienMinor).1 = "child" ∧
    ((cell.fire today alienMinor).2.value?.map (·.rights)) =
      some (.undetermined [movement, children, foreigners]) := by
  and_intros <;> rfl

/-- In a general mobilisation the points on children and on foreigners join the rights, each from
the first day of its law. -/
theorem persons_in_a_mobilisation :
    (cell.fire today mobilisedMinor).1 = "general-mobilisation" ∧
    ((cell.fire lastBefore178 mobilisedMinor).2.value?.map (·.rights)) =
      some (.undetermined [movement]) ∧
    ((cell.fire firstOf178 mobilisedMinor).2.value?.map (·.rights)) =
      some (.undetermined [movement, children]) ∧
    ((cell.fire today mobilisedMinor).2.value?.map (·.rights)) =
      some (.undetermined [movement, entry, children]) ∧
    ((cell.fire lastBefore173 mobilisedAlien).2.value?.map (·.rights)) =
      some (.undetermined [movement]) ∧
    ((cell.fire today mobilisedAlien).2.value?.map (·.rights)) =
      some (.undetermined [movement, foreigners]) ∧
    ((cell.fire today mobilisedBoth).2.value?.map (·.rights)) =
      some (.undetermined [movement, children, foreigners]) := by
  and_intros <;> rfl

/-- In a disaster situation the same points join those on the directive and its gap. -/
theorem persons_in_a_disaster :
    (cell.fire today reliefMinor).1 = "disaster-situation" ∧
    ((cell.fire lastBefore178 reliefMinor).2.value?.map (·.rights)) =
      some (.undetermined [directiveRights, disasterRights2023]) ∧
    ((cell.fire firstOf178 reliefMinor).2.value?.map (·.rights)) =
      some (.undetermined [directiveRights, disasterRights2023, children]) ∧
    ((cell.fire today reliefMinor).2.value?.map (·.rights)) =
      some (.undetermined [directiveRights, disasterRights2023, children]) ∧
    ((cell.fire lastBefore173 reliefAlien).2.value?.map (·.rights)) =
      some (.undetermined [directiveRights, disasterRights2023]) ∧
    ((cell.fire today reliefAlien).2.value?.map (·.rights)) =
      some (.undetermined [directiveRights, disasterRights2023, foreigners]) ∧
    ((cell.fire today reliefBoth).2.value?.map (·.rights)) =
      some (.undetermined [directiveRights, disasterRights2023, children, foreigners]) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovEmergencyPowers
