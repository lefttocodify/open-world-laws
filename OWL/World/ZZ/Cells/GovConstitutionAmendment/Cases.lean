import OWL.World.ZZ.Cells.GovConstitutionAmendment.Encoding

/-!
# Zedland's constitutional amendment: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovConstitutionAmendment

open OWL OWL.Topics.Gov.Constitution.Amendment.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- An ordinary amendment needs one step: the Assembly's vote. -/
theorem ordinary_amendment_is_one_vote :
    (cell.standard day2026).1 = "assembly-vote" ∧
    (cell.standard day2026).2.value? = some { steps := [assemblyVote] } := by
  and_intros <;> rfl

/-- An amendment to Part 1 also needs a referendum, after the Assembly's vote. -/
theorem part_one_adds_a_referendum :
    (cell.fire day2026 { partOne := true }).1 = "part-one" ∧
    (cell.fire day2026 { partOne := true }).2.value? =
      some { steps := [assemblyVote, referendum] } := by
  and_intros <;> rfl

/-- The ordinary answer cites article 91 in both authentic languages. -/
theorem ordinary_amendment_cites_both_languages :
    (cell.standard day2026).2 = .determined { steps := [assemblyVote] } [a91, a91fr] := by
  and_intros <;> rfl

/-- Four sixths of all members is the same threshold as two thirds. -/
theorem four_sixths_is_two_thirds :
    Same.same (cell.standard day2026).2
      (.determined
        { steps := [.vote .legislature
            [{ share := { num := 4, den := 6 }, base := .allMembers, bound := .atLeast }]] }
        [a91]) = true := by
  and_intros <;> rfl

/-- In an Assembly of 99, 66 votes are two thirds of all members and 65 are not. -/
theorem sixty_six_of_ninety_nine :
    twoThirdsOfAllMembers.passes 66 99 = true ∧ twoThirdsOfAllMembers.passes 65 99 = false := by
  and_intros <;> rfl

/-- In a referendum with 1000 votes cast, 500 is not more than half and 501 is. -/
theorem referendum_needs_more_than_half :
    moreThanHalfOfVotesCast.passes 500 1000 = false ∧
    moreThanHalfOfVotesCast.passes 501 1000 = true := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovConstitutionAmendment
