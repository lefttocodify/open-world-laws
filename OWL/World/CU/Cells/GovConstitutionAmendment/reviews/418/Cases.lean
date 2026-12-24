import OWL.World.CU.Cells.GovConstitutionAmendment.Encoding

/-!
# Cuba's constitutional amendment: the cases of review 418

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovConstitutionAmendment

open OWL OWL.Topics.Gov.Constitution.Amendment.V1

/-- Article 226: at least two thirds of all the Assembly's members. -/
def r418_twoThirds : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- Article 110 c): a session needs more than half of all the deputies. -/
def r418_session : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- Article 228: the favourable vote of the majority of the electors. -/
def r418_electors : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .registeredVoters, bound := .moreThan }

/-- Whether a step is the Assembly's vote of article 226, with or without the session's quorum. -/
def r418_assembly : Step → Bool :=
  fun s => s == .vote .legislature [r418_twoThirds] ||
    s == .vote .legislature [r418_twoThirds] [r418_session]

/-- Whether a step is the referendum of article 228. -/
def r418_referendum : Step → Bool := fun s => s == .vote .electorate [r418_electors]

/-- The first day of the cell. -/
def r418_first : Date := { year := 2019, month := 4, day := 10 }

/-- The day Ley 131/2019 starts, in the mirror. -/
def r418_assemblyLaw : Date := { year := 2020, month := 1, day := 16 }

/-- A day after the last dated text the reader read; a later text can end what it says. -/
def r418_today : Date := { year := 2026, month := 12, day := 24 }

/-- A reform with these facts and no other: unamendable. -/
def r418_unamendable : Local :=
  { referendumMatter := false, unamendable := true,
    exceptional := false, rejectedBefore := false, rulesOf1996 := false }

/-- A reform with these facts and no other: referendumMatter, unamendable. -/
def r418_referendumMatter_unamendable : Local :=
  { referendumMatter := true, unamendable := true,
    exceptional := false, rejectedBefore := false, rulesOf1996 := false }

/-- A reform with these facts and no other: exceptional. -/
def r418_exceptional : Local :=
  { referendumMatter := false, unamendable := false,
    exceptional := true, rejectedBefore := false, rulesOf1996 := false }

/-- A reform with these facts and no other: referendumMatter, exceptional. -/
def r418_referendumMatter_exceptional : Local :=
  { referendumMatter := true, unamendable := false,
    exceptional := true, rejectedBefore := false, rulesOf1996 := false }

/-- A reform with these facts and no other: rejectedBefore. -/
def r418_rejectedBefore : Local :=
  { referendumMatter := false, unamendable := false,
    exceptional := false, rejectedBefore := true, rulesOf1996 := false }

/-- A reform with these facts and no other: referendumMatter, rejectedBefore. -/
def r418_referendumMatter_rejectedBefore : Local :=
  { referendumMatter := true, unamendable := false,
    exceptional := false, rejectedBefore := true, rulesOf1996 := false }

/-- The day before the Constitution came into force is outside the cell. -/
theorem r418_day_before_is_outside :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- On the first day, the standard amendment passes the Assembly by two thirds of all members. -/
theorem r418_first_day_assembly_vote :
    (cell.standard r418_first).2.value?.map (fun a => a.steps.any r418_assembly) =
      some true := by
  and_intros <;> rfl

/-- On the first day, the standard amendment needs no referendum. -/
theorem r418_first_day_no_referendum :
    (cell.standard r418_first).2.value?.map (fun a => a.steps.any r418_referendum) =
      some false := by
  and_intros <;> rfl

/-- Under Ley 131/2019 the standard amendment still passes the Assembly by two thirds. -/
theorem r418_assembly_law_vote :
    (cell.standard r418_assemblyLaw).2.value?.map (fun a => a.steps.any r418_assembly) =
      some true := by
  and_intros <;> rfl

/-- On a later date, the standard amendment passes the Assembly and no referendum. -/
theorem r418_today_standard :
    (cell.standard r418_today).2.value?.map (fun a => a.steps.any r418_assembly) =
        some true ∧
      (cell.standard r418_today).2.value?.map (fun a => a.steps.any r418_referendum) =
        some false := by
  and_intros <;> rfl

/-- Article 229: the pronouncements it names are never reformed, so no steps adopt such a reform,
and the branch is not the standard one. -/
theorem r418_unamendable_first_day :
    ((cell.fire r418_first r418_unamendable).1 ==
          (cell.standard r418_first).1) = false ∧
      (cell.fire r418_first r418_unamendable).2.value? = none := by
  and_intros <;> rfl

/-- Article 229 holds even where the reform is also one of article 228's matters. -/
theorem r418_unamendable_referendum_matter :
    (cell.fire r418_today r418_referendumMatter_unamendable).2.value? = none := by
  and_intros <;> rfl

/-- Article 236.2 of Ley 131/2019: from its first day, no amendment is adopted during an
exceptional or disaster situation. -/
theorem r418_exceptional_first_day_of_assembly_law :
    ((cell.fire r418_assemblyLaw r418_exceptional).1 ==
          (cell.standard r418_assemblyLaw).1) = false ∧
      (cell.fire r418_assemblyLaw r418_exceptional).2.value? = none := by
  and_intros <;> rfl

/-- Article 236.2 also stops a reform of article 228's matters. -/
theorem r418_exceptional_referendum_matter :
    (cell.fire r418_today r418_referendumMatter_exceptional).2.value? = none := by
  and_intros <;> rfl

/-- Article 248.2 of Ley 131/2019: a request the Assembly rejected is not taken up again, from the
law's first day. -/
theorem r418_rejected_first_day_of_assembly_law :
    ((cell.fire r418_assemblyLaw r418_rejectedBefore).1 ==
          (cell.standard r418_assemblyLaw).1) = false ∧
      (cell.fire r418_assemblyLaw r418_rejectedBefore).2.value? = none := by
  and_intros <;> rfl

/-- The same on a later date, for a reform of article 228's matters too. -/
theorem r418_rejected_today :
    (cell.fire r418_today r418_referendumMatter_rejectedBefore).2.value? = none := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovConstitutionAmendment
