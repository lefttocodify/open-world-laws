# Spain's corporate income tax rate: review 228

A dual-model reading, assigned by issue #228 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Tax/CorporateIncomeRate/V1.lean`, and Core's `Schedule.lean`.
- The cell's `cell.toml` and `Local.lean`. `Local.lean` names the kinds of company the author found, with the articles that set them apart, in long comments, and its header gives two of the rates of 2015. So the reader knew the classes, and that 25 per cent is a rate of letters i) and k), before the search.
- `docs/cells.md`, for how a version follows a commencement clause that speaks of tax periods.
- The text mirror at the pinned commit `73bd99dad123`.

`main`'s log was not listed for this cell. The cell has no earlier review.

The searches of the mirror, in `ES` at `73bd99dad123`:

1. The Law 27/2014, every provision and wording: `tipo de gravamen`, `tipo impositivo`, `tipo general`, `tipo reducido`, and `tributarán al` with a figure.
2. Every norm: `Impuesto sobre Sociedades`, and in the norms other than the Law 27/2014 the same with `tipo`, `gravamen` or `exento`. None sets another rate of this tax.
3. The Law 7/2024: `períodos impositivos que se inicien`, for the day from which each change applies.
4. Read: articles 2, 6, 7, 9, 15 bis, 29, 43, 45, 58, 69, 101, 105, 112, 113 and 115 of the Law 27/2014, with its repealing provision and the transitional and final provisions on rates.

## Provisions found

Of the Law 27/2014 (`boe-a-2014-12328`), unless another law is named. A date stands for the day the tax period begins.

- The twelfth final provision: in force on 1 January 2015, for the tax periods that begin from that day.
- Article 29.1: the general rate is 25 per cent. A new company that carries on an economic activity pays 15 per cent in its first period with a positive base and in the next, save where the article gives a lower rate. From 1 January 2023, 23 per cent for a turnover under 1 million euros in the period before. In the wording of 22 December 2024, 17 per cent to 50,000 euros and 20 per cent above for those, and 20 per cent for a company of article 101.
- The thirty-fourth transitional provision, for the periods that begin in 2015: 28 per cent in general; 25 per cent for the kinds of letter i) and for the small companies of letter k); 33 per cent for hydrocarbons; and 25 per cent to 300,000 euros and 28 above for a company of article 101.
- The Law 7/2024 (`boe-a-2024-26694`), eighth final provision, numbers three and eight: the new wording of article 29 and the forty-fourth transitional provision are for the periods that begin from 1 January 2025.
- The forty-fourth transitional provision. A turnover under 1 million: 21 and 22 per cent in 2025, 19 and 21 in 2026. A company of article 101: 24, 23, 22 and 21 per cent from 2025 to 2028.
- Article 29.2 to 29.6: protected cooperatives, 20 per cent, and from 2025 three points under the rates of article 29.1; credit cooperatives, the general rate, and from 2025 the rates of article 29.1; the entities of the Law 49/2002, 10 per cent; investment companies and funds, 1; pension funds, 0; credit institutions and hydrocarbons, 30; storage of the hydrocarbons of others, 25.
- Article 69: a tax group has the rate of the entity that represents it, and 30 per cent where it holds a credit institution.
- Articles 112.3 and 115.1: common woodland and shipping companies, the general rate.
- Articles 6.2 and 9.1: who does not pay the tax.
- The twenty-second transitional provision: companies set up in 2013 and 2014, and those under the twelfth additional provision of the text of 2004, keep the text of 2004. The first and third final provisions: cooperatives and the SOCIMI, under laws of their own. The mirror holds none of the three.
- Article 2.2: the tax regimes of the Basque territories and Navarre are apart. The topic leaves other tiers to their own cells.

## Classes found in the text

`Local` has a fact for every class above. Those whose rate the text gives have a case each. Those that the text sends to a law the mirror does not hold are the companies of 2013 and 2014, those of the reduced rate for jobs, the SOCIMI, the especially protected cooperatives, and others that the repealing provision keeps.

## Points the text leaves open

- The rate of a protected cooperative that pays the general rate from 2025. Three points under 25 is 22 per cent, and article 29.2 says «siempre que el tipo resultante no supere el 20 por ciento». The words do not say whether the rate is then 20 per cent or the general one. The same for one of article 101 in 2025, with 21 per cent.
- Whether the «tipo general» of article 115.1 and article 112.3 takes in the lower rates for a small turnover.
- The rate of a new cooperative from 2025.
- A political party on its income that is not exempt.
- The part of a grouping's base for members who are not resident.

## Cases

Forty-seven cases were written from the text alone, before the encoding was read: the day before the cell; the general rate in each period; small companies on each side of each change, 31 December 2024 among them; new companies; and one or two for each kind with a rate of its own.

Before the commit that holds them, the cases were type-checked against an empty stand-in cell, with the cell's `Local` module built and nothing else of the cell.

## After the encoding was read

Of the forty-seven blind cases, forty-four hold and are in `Cases.lean` as they were written. Three are withdrawn, with the companies and rates that they alone used.

Where the reader had left a point open, the cell answers so:

- A protected cooperative at the general rate from 2025 is left to a person, on the clause of 20 per cent. One of article 101 or under 1 million euros is left to a person while the forty-fourth transitional provision gives a rate for its size.
- A new protected cooperative pays 12 per cent from 2025, since the 15 per cent of new companies is one of the rates of article 29.1.
- A shipping company and a community that owns woodland, under 1 million euros, pay 23 per cent in 2023 and 2024, where the wording of article 29.1 makes the 23 per cent part of the general rate. From 2025 the point is left to a person.
- A political party's rate is a gap, for the Organic Law 8/2007.
- A grouping is answered for the part of its members resident in Spain alone.

The reader finds each of these supported by the text.

## Mismatches

- `r228_new_banks_pay_15`: withdrawn. The clause of article 29.1 says when the 15 per cent yields, and does not say in terms that it displaces the 30 per cent of article 29.6. See "Points for a maintainer to judge".
- `r228_a_cooperative_of_article_101_in_2027` and `r228_a_cooperative_of_small_turnover_in_2026`: withdrawn. The text does not say whether the three points come off the rates that article 29.1 writes or those of the forty-fourth transitional provision. The reader had seen that the cap was open, and not that the base was.

## Provisions that only one side found

Three of the author's and ten of the reader's. `review.toml` says why each changes no answer. Article 17.6 of the Law 7/2024 is the one that taught the reader something: it names the bonus of the especially protected cooperatives, which the reader had left open without words to rest on.

## Citations

Each of the cell's seventy-five quotes was searched for in its snapshot at the pinned commit, with runs of white space taken as one space. Each is there, and no snapshot is a marker. Each quote supports what rests on it: article 29 in its three wordings and the two transitional provisions, the rates; paragraph Tres of the eighth final provision of the Law 7/2024, the first day of the version of 2025; articles 69, 112 and 115, the groups, the woodland and the shipping companies; articles 6, 9, 43, 44 and 45, those who do not pay; and the provisions that send a class to a text that the mirror does not hold.

## Classes

- Banks and hydrocarbon companies: `credit-institution`, `hydrocarbons`; new ones, `new-in-article-29-6`.
- Storage of the hydrocarbons of others: `hydrocarbon-storage`.
- New companies: `new-company`; those of 2013 and 2014, `set-up-in-2013-or-2014`; those of the reduced rate for jobs, `reduced-rate-for-jobs`.
- By size: `reduced-size`, and from 2023 `under-one-million`; from 2016 to 2022 the text has no rate by size.
- In 2015, the kinds of letter i), `letter-i`; the companies of letter k), `letter-k`, with a branch for each meeting with another class.
- Cooperatives: `protected-cooperative`, `especially-protected-cooperative`, `credit-cooperative`, `protected-credit-cooperative`, `other-cooperative`.
- The entities of the Law 49/2002: `law-49-2002`. Investment companies and funds: `one-per-cent`. Pension funds: `pension-fund`.
- A tax group with a bank: `credit-group`. A tax group without one: the branch of the entity that represents it.
- Common woodland: `letter-i` in 2015, `common-woodland` from 2016. Shipping companies: `tonnage-regime`.
- The SOCIMI, `socimi`; parties, `political-party`; those under another law or a treaty, `other-law`.
- Those who do not pay: `exempt`, `income-attribution`, `grouping`.
- The Canary Islands special zone, the Basque territories and Navarre: left out by the topic.

## Points for a maintainer to judge

- A new credit institution or hydrocarbon company. The cell leaves it to a person whether it pays 15 or 30 per cent. The reader first read the clause «excepto si, de acuerdo con lo previsto en este artículo, deban tributar a un tipo inferior» as settling it: the clause speaks of the other rates of the article, and lets the lower ones alone prevail. The reader withdrew the case because the words do not say so in terms. A maintainer who finds the clause enough would have the cell answer 15 per cent, and the same for the new storage companies, protected cooperatives and credit cooperatives that the cell leaves to a person on the same clause.

## Points the cell's notes could say

- The ninth final provision lets the budget law change the rates of this tax. The notes do not name it. It is the reason to look at each year's budget law, and the mirror holds none for 2015 or later.

## The mutation check

`owl review --mutants`, the default run, found 152 places to change and made eight changes. Four were caught. The other four do not build, since a schedule must start at zero, and so test nothing.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The laws that the cell names as gaps, which the mirror does not hold: the text of 2004, the Laws 20/1990 and 11/2009, the Organic Law 8/2007, the Law 9/2012 and the treaties.
- The laws that made the wordings of 2021 and 2023, for transitional rules of their own. The mirror does not hold them.
- Every meeting of two classes in every year. The cases take the main ones; the branches for the others were read, and not run.
- The 144 changes that the default mutation run did not make.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Opus 5.6: two models of one family, and where they agree, the agreement of two models of one family is weaker evidence than that of two families.
