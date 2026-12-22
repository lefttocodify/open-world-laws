import OWL.World.ZZ.Cells.CivicDirectDemocracy.Encoding

/-!
# Zedland's direct democracy: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicDirectDemocracy

open OWL OWL.Topics.Civic.DirectDemocracy.V1

/-- A day in 2010. -/
def day2010 : Date := { year := 2010, month := 3, day := 1 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- A referendum on an Act since the Referendums Act: 50,000 signatures within 100 days as the
text counts them, a vote of the voters that repeals the Act by more than half of the votes cast,
and never on taxes or the budget. -/
def referendum2012 : Device :=
  { signatures := .determined (.number 50000) [r2petition]
    period := .determined { count := 100, unit := .unqualifiedDay } [r2petition]
    steps :=
      .determined
        [.vote .electorate
          [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]]
        [r2repeal]
    excluded := .determined [.tax, .budget] [r3] }

/-- Before the Referendums Act, voters could force no vote: each way is "no rule", resting on
the searches. -/
theorem no_way_before_2012 :
    (cell.standard day2010).1 = "constitution-only" ∧
    ((cell.standard day2010).2.map (·.initiative)).value? = some (.noRule searches []) ∧
    ((cell.standard day2010).2.map (·.referendum)).value? = some (.noRule searches []) ∧
    ((cell.standard day2010).2.map (·.agenda)).value? = some (.noRule searches []) := by
  and_intros <;> rfl

/-- An amendment to Part 1 has gone to the voters since 2001. -/
theorem part_one_goes_to_the_voters :
    ((cell.standard day2010).2.map (·.mandatory)).value? =
      some (.determined [.constitution (.part "Part 1")] [c92]) ∧
    ((cell.standard day2026).2.map (·.mandatory)).value? =
      some (.determined [.constitution (.part "Part 1")] [c92]) := by
  and_intros <;> rfl

/-- Since 2012, voters can force a referendum on an Act. -/
theorem referendum_since_2012 :
    (cell.standard { year := 2012, month := 9, day := 1 }).1 = "referendums-act" ∧
    ((cell.standard day2026).2.map (·.referendum)).value? =
      some (.determined referendum2012 [r2petition, r2repeal, r3]) := by
  and_intros <;> rfl

/-- The subjects excluded are a set: budget and taxes, in either order. -/
theorem excluded_in_any_order :
    Same.same referendum2012
      { signatures := .determined (.number 50000) [r2petition]
        period := .determined { count := 100, unit := .unqualifiedDay } [r2petition]
        steps :=
          .determined
            [.vote .electorate
              [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]]
            [r2repeal]
        excluded := .determined [.budget, .tax] [r3] } = true := by
  and_intros <;> rfl

/-- A proposal to the Assembly needs 10,000 signatures; no text gives a time to gather them,
and the Assembly must vote on it within 6 months. -/
theorem proposal_to_the_assembly :
    ((cell.standard day2026).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 10000) [r4proposal]
            period := .noRule proposalSearches [r4proposal]
            steps :=
              .determined
                [.deadline { count := 6, unit := .month } .unstated,
                  .vote .legislature
                    [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]]
                [r4proposal, r4passed]
            excluded := .determined [] [r4proposal] }
          [r4proposal, r4passed]) := by
  and_intros <;> rfl

/-- Voters still cannot put a proposal of their own to a vote of the voters. -/
theorem no_initiative :
    ((cell.standard day2026).2.map (·.initiative)).value? =
      some (.noRule searches [r2petition, r4proposal]) := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.CivicDirectDemocracy
