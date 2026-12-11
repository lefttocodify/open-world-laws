import OWL.Topics.Tax.CorporateIncomeRate.V1

/-!
# Spain's corporate income tax rate: what the rule turns on

The Law 27/2014 on the corporate income tax gives rates of their own to credit institutions and to
companies that explore for and exploit hydrocarbons, to new companies, and to companies by the
turnover of their tax period before; and for the tax periods that begin in 2015, letter k) of its
thirty-fourth transitional provision gives one by turnover and staff. So the rule turns on the
company's sector, on whether it is new, on its turnover and, in 2015, on letter k).
-/

namespace OWL.World.ES.Cells.TaxCorporateIncomeRate

/-- The sectors to which article 29.6 gives a rate of their own. -/
inductive Sector where
  /-- A credit institution, an entidad de crédito, other than a credit cooperative or a rural
  bank, to which article 29.2 gives a rule of its own. -/
  | credit
  /-- A company that explores for, investigates and exploits deposits and underground storage of
  hydrocarbons, as the Law 34/1998 on the hydrocarbon sector says, on the profit of those
  activities. -/
  | hydrocarbons
  /-- Any sector that article 29.6 does not single out. -/
  | general
  deriving DecidableEq, Repr

/-- The company's place among the thresholds of article 29.1 and article 101. -/
inductive Turnover where
  /-- The net turnover of the tax period before, counted as article 101.2 and 101.3 say, was under
  1 million euros, and the company is not an entidad patrimonial of article 5.2. Such a company
  meets article 101 too. -/
  | micro
  /-- The company meets article 101, an entidad de reducida dimensión: the net turnover of the tax
  period before was under 10 million euros, or article 101.4 keeps it in the article, and it is
  not an entidad patrimonial. Its turnover was not under 1 million euros. -/
  | medium
  /-- Neither: the company does not meet article 101, or it is an entidad patrimonial. -/
  | large
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The company's sector, where article 29.6 gives it a rate of its own. -/
  sector : Sector
  /-- Whether the company is a new company that carries on an economic activity, as article 29.1
  says, in the first tax period in which its taxable base is positive or in the next. -/
  newCompany : Bool
  /-- The company's place among the thresholds of turnover. -/
  turnover : Turnover
  /-- For a tax period that begins in 2015, whether the company meets letter k) of the
  thirty-fourth transitional provision: a net turnover in its tax periods begun in 2015 under 5
  million euros, an average staff under 25, and the conditions on staff the letter sets. -/
  letterK : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.TaxCorporateIncomeRate
