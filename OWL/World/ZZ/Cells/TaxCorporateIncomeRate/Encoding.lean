import OWL.World.ZZ.Cells.TaxCorporateIncomeRate.Local

/-!
# Zedland's company tax: the encoding

The Company Tax Act 2014 charges company tax at 20 per cent of the first 100,000.00 of a company's
profit for the year and at 25 per cent of the rest, from 1 January 2015. A bank pays at the rates
in Schedule 3 of the Act, which the text mirror does not hold. The law is invented.
-/

namespace OWL.World.ZZ.Cells.TaxCorporateIncomeRate

open OWL OWL.Topics.Tax.CorporateIncomeRate.V1

/-- Company Tax Act 2014, section 4: the rates. -/
def s4 : Cite :=
  { source := "ZZ", provision := "company-tax-act/4", version := "2015-01-01", language := "en"
    quote := "Company tax is charged at 20 per cent of the first 100,000.00 of a company's profit \
      for the year, and at 25 per cent of the rest." }

/-- Company Tax Act 2014, section 5: banks. -/
def s5 : Cite :=
  { source := "ZZ", provision := "company-tax-act/5", version := "2015-01-01", language := "en"
    quote := "A bank pays company tax at the rates set out in Schedule 3." }

/-- A bank pays at the rates in Schedule 3, which the mirror does not hold. -/
def bank : Exception Local Answer :=
  { name := "bank"
    summary := "The company is a bank."
    basis := [s5]
    applies := fun _ l => l.bank
    outcome := fun _ _ =>
      .undetermined
        [.gap "the rates for banks in Schedule 3 of the Company Tax Act 2014, which the text \
          mirror does not hold"] }

/-- Since the Company Tax Act came into force: 20 per cent of the first 100,000.00, and 25 per
cent of the rest. -/
def sinceCompanyTaxAct : Rule Local Answer :=
  { inForce := { start := { year := 2015, month := 1, day := 1 } }
    general :=
      { name := "company"
        summary := "A company that is not a bank."
        basis := [s4]
        outcome := fun _ _ =>
          .determined
            { rates :=
                { bands :=
                    [{ above := { minor := 0, currency := "ZZD" }
                       rate := { num := 20, den := 100 } },
                      { above := { minor := 10000000, currency := "ZZD" }
                        rate := { num := 25, den := 100 } }]
                  marginal := true } }
            [s4] }
    exceptions := [bank] }

/-- Zedland's company-tax cell. The standard company is not a bank. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2015, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { bank := false }
    versions := [sinceCompanyTaxAct] }

end OWL.World.ZZ.Cells.TaxCorporateIncomeRate
