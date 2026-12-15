import OWL.Core

/-!
# Standard rate of consumption tax, version 1

The topic `tax.vat-standard-rate`.

- Question: what is the standard rate of the general consumption tax?
- Standard facts: none, `NoFacts`. The sale is of goods or services to which no reduced rate, zero
  rate or exemption applies, is in no other class the law treats differently, and is made in the
  main territory of the jurisdiction by a business that is registered for the tax.
- Answer: `Answer.rate`, the standard rate as a `Ratio` of the price before the tax, such as 21 per
  cent. A general consumption tax is one charged on most sales of goods and services, whatever its
  name: a value added tax, a goods and services tax or a sales tax.
- Silence: where no general consumption tax is charged at this tier, the answer is `noRule`. Where
  the law leaves the rate to the tiers below, it is `delegated` to `.below`. Where one tax is
  shared between tiers, each tier's cell answers the part that its own law charges.
- Checklist: none.
- Left out of version 1: reduced and zero rates, and exemptions; a territory of the jurisdiction
  that has a consumption tax of its own, or none, which a cell notes; taxes on particular goods,
  such as fuel or tobacco; and when the tax is due and who pays it to the state.
-/

namespace OWL.Topics.Tax.VatStandardRate.V1

open OWL

/-- The standard rate of the general consumption tax. -/
structure Answer where
  /-- The rate, as a share of the price before the tax. -/
  rate : Ratio
  deriving DecidableEq, Repr

/-- An answer holds no outcome inside it, so no blocker. -/
instance : HasBlockers Answer := HasBlockers.plain Answer

/-- Two answers mean the same when their rates are equal as fractions. -/
instance : Same Answer := ⟨fun a b => Same.same a.rate b.rate⟩

/-- The topic `tax.vat-standard-rate`, version 1. -/
abbrev topic : Topic :=
  { id := "tax.vat-standard-rate"
    version := 1
    title := "Standard rate of consumption tax"
    question := "What is the standard rate of the general consumption tax?"
    silence := "With no general consumption tax at this tier, the answer is noRule. A rate left to \
      the tiers below is delegated to them."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Tax.VatStandardRate.V1
