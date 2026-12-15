import OWL.Core

/-!
# Corporate income tax rate, version 1

The topic `tax.corporate-income-rate`.

- Question: what is the standard corporate income tax rate?
- Standard facts: none, `NoFacts`. The company is resident in the jurisdiction and is not a bank,
  an insurer, in the oil and gas sector or in any other class the law treats differently. It is
  larger than any threshold the law sets for small or new companies by turnover, staff or age, and
  its profit for the year comes from trading, not from investments.
- Answer: `Answer.rates`, Core's `Schedule` of rates by the company's taxable profit for the year:
  one band from zero where the rate is flat, or several where it depends on the profit, marginal
  or not as the law says. A surcharge charged on the tax itself is part of the rate: 15 per cent
  with a surcharge of 5.5 per cent of the tax is 15.825 per cent.
- Silence: where no tax on the income of companies is charged at this tier, the answer is
  `noRule`. Where the law leaves the rate to the tiers below, it is `delegated` to `.below`.
- Checklist: none. A rate the law sets for a kind of company, by what the company is or does, its
  sector included, as for banks, for small companies or for the oil and gas sector, is an exception
  in the cell's rule, like the rate of any other class the law treats differently.
- Left out of version 1: minimum taxes, including a minimum on the profit of large groups; special
  regimes for zones and for kinds of income, which turn on where the company works or on what its
  income is, not on what the company is or does; taxes on the income of companies at other tiers,
  which those tiers' cells answer; taxes withheld on dividends; and a tax charged only when profit
  is distributed, which a cell answers with its rate on the profit distributed, before the tax, and
  notes.
-/

namespace OWL.Topics.Tax.CorporateIncomeRate.V1

open OWL

/-- The standard rates of the tax on a company's profit. -/
structure Answer where
  /-- The rates by taxable profit for the year. -/
  rates : Schedule
  deriving DecidableEq, Repr

/-- An answer holds no outcome inside it, so no blocker. -/
instance : HasBlockers Answer := HasBlockers.plain Answer

/-- Two answers mean the same when their schedules do. -/
instance : Same Answer := ⟨fun a b => Same.same a.rates b.rates⟩

/-- The topic `tax.corporate-income-rate`, version 1. -/
abbrev topic : Topic :=
  { id := "tax.corporate-income-rate"
    version := 1
    title := "Corporate income tax rate"
    question := "What is the standard corporate income tax rate?"
    silence := "With no tax on the income of companies at this tier, the answer is noRule. A rate \
      left to the tiers below is delegated to them."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Tax.CorporateIncomeRate.V1
