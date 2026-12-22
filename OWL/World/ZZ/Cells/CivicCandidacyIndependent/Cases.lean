import OWL.World.ZZ.Cells.CivicCandidacyIndependent.Encoding

/-!
# Zedland's independent candidacy: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicCandidacyIndependent

open OWL OWL.Topics.Civic.Candidacy.Independent.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- A person stands for the Assembly without a party with 200 signatures and a deposit of
1,000.00, and no body is named to check the nomination. -/
theorem assembly_by_200_voters :
    ((cell.standard day2026).2.map (·.lowerChamber)).value? =
      some
        (.determined
          (.independent (.determined [.members .electorate (.number 200)] [s10])
            (.determined { minor := 100000, currency := "ZZD" } [s10deposit])
            (.determined [] [s10]))
          [s10, s10deposit]) := by
  and_intros <;> rfl

/-- A candidate for President needs 5,000 signatures, which the Electoral Commission checks and
must accept if enough are valid. The Act sets no deposit, which rests on the searches. -/
theorem president_by_5000_voters :
    ((cell.standard day2026).2.map (·.headOfState)).value? =
      some
        (.determined
          (.independent (.determined [.members .electorate (.number 5000)] [s11])
            (.noRule depositSearches [s11])
            (.determined [.formal .electionBody] [s11check]))
          [c33, s11, s11check]) := by
  and_intros <;> rfl

/-- There is no upper chamber to stand for. -/
theorem no_upper_chamber :
    ((cell.standard day2026).2.map (·.upperChamber)).value? =
      some (.notApplicable "The Assembly has a single chamber." [c20]) := by
  and_intros <;> rfl

/-- A commission bound to accept a valid nomination is not one free to refuse a candidate. -/
theorem formal_check_is_not_judgment :
    Same.same (Vetting.formal .electionBody) (Vetting.judgment .electionBody) = false := by
  and_intros <;> rfl

/-- The day before the Elections Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 2005, month := 6, day := 30 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.CivicCandidacyIndependent
