import OWL.Core

/-!
# Pension age, version 1

The topic `labor.pension-age`.

- Question: at what age does the statutory pension start?
- Standard facts: `standardPerson`, a person born on 1 July 1960 who has paid into the statutory
  scheme without a break since the age of 22, and lives in the jurisdiction. The date of birth is
  in the facts because many laws set the age by it.
- Answer: `men` and `women`, the age from which a man and a woman with those facts may draw the
  statutory old-age pension in full, with no reduction for drawing it early, each an `Age`. Where
  the age turns on the years paid in, it is the age the standard person reaches with theirs. A cell
  whose law sets the age by date of birth writes the schedule as Core's `Cohorts`, and answers with
  its row for the date of birth in the facts.
- Silence: where no written rule at this tier sets up a statutory old-age pension, the answer is
  `noRule`. A law that sets one age for everyone answers the same age for men and women, citing
  the same text.
- Checklist: none. Other ages for people in arduous work, for people with disabilities, for mothers
  of several children or for any other class the law treats differently are exceptions in the
  cell's rule.
- Left out of version 1: drawing the pension early with a reduction, or late with an increase;
  pensions of civil servants and other schemes of their own; pensions that are paid only on a test
  of means; the amount of the pension; and people whose legal sex is neither male nor female, whom
  a later version should ask about.
-/

namespace OWL.Topics.Labor.PensionAge.V1

open OWL

/-- The inputs of the standard question. -/
structure Facts where
  /-- The person's date of birth. -/
  born : Date
  /-- The age from which the person has paid into the statutory scheme without a break. -/
  careerStart : Nat
  deriving DecidableEq, Repr

/-- The standard person: born on 1 July 1960, paying in without a break since the age of 22. -/
def standardPerson : Facts :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22 }

/-- The ages from which the statutory pension may be drawn in full. -/
structure Answer where
  /-- For a man. -/
  men : Outcome Age
  /-- For a woman. -/
  women : Outcome Age
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its two outcomes. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.men ++ blockersOf a.women⟩

/-- Two answers mean the same when both of their outcomes do. -/
instance : Same Answer := ⟨fun a b => Same.same a.men b.men && Same.same a.women b.women⟩

/-- The topic `labor.pension-age`, version 1. -/
abbrev topic : Topic :=
  { id := "labor.pension-age"
    version := 1
    title := "Pension age"
    question := "At what age does the statutory pension start?"
    silence := "With no written statutory old-age pension at this tier, the answer is noRule. One \
      age for everyone is the same age for men and women."
    Facts := Facts
    standard := standardPerson
    Answer := Answer }

end OWL.Topics.Labor.PensionAge.V1
