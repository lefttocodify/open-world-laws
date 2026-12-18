import OWL.Topics.Tax.CorporateIncomeRate.V1

/-!
# Spain's corporate income tax rate: what the rule turns on

The Law 27/2014 on the corporate income tax gives kinds of company a rate, or a rule on their rate,
of their own. Article 29 does so for cooperatives, the entities of the Law 49/2002, some investment
companies and funds, pension funds, credit institutions, companies that explore for and exploit
hydrocarbons, and companies that only store the hydrocarbons of others; article 69 for a tax group
that holds a credit institution; article 112 for the communities that own common woodland; and
article 115 for the shipping companies taxed by the tonnage of their ships. The law sends other
kinds to laws of their own: cooperatives, the especially protected among them, and the SOCIMI in
its first and third final provisions, political parties in article 9, and more in its repealing
provision. And it charges no tax on the
entities that article 9.1 exempts, on those whose income article 6 attributes to their members, or
on the groupings of articles 43 to 45 for their members' part.

It gives rates of their own to new companies, by article 29.1; sends those set up in 2013 or 2014,
and those that had taken up a reduced rate for jobs, to the law before it, by its twenty-second
transitional provision; and gives rates to companies by the turnover of their tax period before.
For the tax periods that begin in 2015, letters i) and k) of its thirty-fourth transitional
provision give 25 per cent to kinds and sizes of their own. So the rule turns on the company's
kind, on its standing as a new company or under the law before, on its turnover and, in 2015, on
letters i) and k).
-/

namespace OWL.World.ES.Cells.TaxCorporateIncomeRate

/-- The kinds of company to which the law gives a rate, or a rule on their rate, of their own. -/
inductive Sector where
  /-- A credit institution, an entidad de crédito, other than a credit cooperative or a rural
  bank, to which article 29.2 gives a rule of its own. -/
  | credit
  /-- A company that explores for, investigates and exploits deposits and underground storage of
  hydrocarbons, as the Law 34/1998 on the hydrocarbon sector says, on the profit of those
  activities. -/
  | hydrocarbons
  /-- A company whose only activity is to store the hydrocarbons of others, as article 29.6, third
  paragraph, says. -/
  | storage
  /-- A cooperative that is fiscally protected, a sociedad cooperativa fiscalmente protegida, and
  is neither especially protected nor a credit cooperative or a rural bank, on its results other
  than the extra-cooperative ones. -/
  | cooperative
  /-- A cooperative that is especially protected, a cooperativa especialmente protegida, and is not
  a credit cooperative or a rural bank, on its results other than the extra-cooperative ones. -/
  | especiallyProtected
  /-- A credit cooperative or a rural bank, a cooperativa de crédito or caja rural, that is not
  fiscally protected, on its results other than the extra-cooperative ones. -/
  | creditCooperative
  /-- A credit cooperative or a rural bank that is fiscally protected too, on the same results. -/
  | protectedCredit
  /-- Any other cooperative: one that is neither fiscally protected nor a credit cooperative or a
  rural bank. -/
  | unprotected
  /-- An entity to which the tax regime of the Law 49/2002 on non-profit entities applies, as
  article 29.3 says. -/
  | charity
  /-- An investment company or fund of article 29.4 a) to d), on the conditions those letters set
  for the tax period, or the mortgage market regulation fund of its letter e). An investment
  company in liquidation to which the forty-first transitional provision goes on applying letter
  a) is one. -/
  | investment
  /-- A pension fund under the text that the Real Decreto Legislativo 1/2002 approved, as article
  29.5 says. -/
  | pension
  /-- An entity that meets the Law 11/2009 on the Sociedades Anónimas Cotizadas de Inversión en el
  Mercado Inmobiliario, the SOCIMI, as the third final provision says. -/
  | socimi
  /-- A political party, which article 9.4 exempts in part on the terms of the Organic Law 8/2007,
  on its income that is not exempt. -/
  | party
  /-- A company in the regime of articles 113 to 117, for shipping companies taxed by the tonnage
  of their ships. -/
  | shipping
  /-- A community that owns common woodland, a comunidad titular de montes vecinales en mano
  común, as article 112 and letter i) 9.º of the thirty-fourth transitional provision say. -/
  | woodland
  /-- A tax group, a grupo fiscal, that holds a credit institution on the terms of article
  58.5. -/
  | creditGroup
  /-- An entity that article 9.1 exempts from the tax entirely, such as the State. -/
  | exempt
  /-- An entity in the regime of income attribution, as article 6 says, on the income that article
  15 bis.12 does not tax. -/
  | attributed
  /-- An economic interest grouping, Spanish or European, or a temporary joint venture, an unión
  temporal de empresas, in the regime of articles 43 to 47, on the part of its taxable base
  attributable to members resident in Spain. -/
  | grouping
  /-- An entity to which a provision of another law that the repealing provision keeps in force for
  this tax, the provision of the Law 9/2012 to which article 7.1 sends the Fondos de Activos
  Bancarios, or a treaty, gives a rate or an exemption of its own, and that is of no kind above. -/
  | kept
  /-- Any kind that none of the others names. -/
  | general
  deriving DecidableEq, Repr

/-- What the law gives the company for being new, or for what the law before this one gave it. -/
inductive Standing where
  /-- A new company that carries on an economic activity, as article 29.1 says, in the first tax
  period in which its taxable base is positive or in the next: not one set up from 1 January 2013
  to 31 December 2014, and not an entidad patrimonial of article 5.2, to which article 29.1 denies
  the rate. -/
  | recent
  /-- A new company that carries on an economic activity, set up from 1 January 2013 to 31
  December 2014, as the twenty-second transitional provision says, in the first tax period in
  which its taxable base is positive or in the next. -/
  | early
  /-- A company that had taken up the twelfth additional provision of the text of 2004 for tax
  periods that began before 1 January 2015, as the second paragraph of the twenty-second
  transitional provision says, and is neither of the two above. -/
  | jobs
  /-- None of these. -/
  | settled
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
  /-- The company's kind, where the law gives it a rate, or a rule on its rate, of its own. -/
  sector : Sector
  /-- What the law gives the company for being new, or for what the law before gave it. -/
  standing : Standing
  /-- The company's place among the thresholds of turnover. -/
  turnover : Turnover
  /-- For a tax period that begins in 2015, whether the company meets letter k) of the
  thirty-fourth transitional provision: a net turnover in its tax periods begun in 2015 under 5
  million euros, an average staff under 25, and the conditions on staff the letter sets. -/
  letterK : Bool
  /-- For a tax period that begins in 2015, whether the company is of a kind that letter i) of the
  thirty-fourth transitional provision lists in its numbers 1.º, 2.º and 4.º to 8.º: a mutual
  insurer, a mutual benefit society or a mutual that works with the Social Security; a mutual
  guarantee or reguarantee company; a professional association, a business association, an
  official chamber or a trade union; a non-profit entity outside the Law 49/2002; an employment
  promotion fund; a union, federation or confederation of cooperatives; or the State ports body or
  a port authority. The cell reads it only for a company of the `general` sector. -/
  letterI : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.TaxCorporateIncomeRate
