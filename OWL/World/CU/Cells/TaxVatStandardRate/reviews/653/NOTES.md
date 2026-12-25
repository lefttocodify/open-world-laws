# Cuba's standard rate of consumption tax: review 653

## Read before the cases

I read the topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md` and
the texts of the mirror at the pinned commit. I did not open the cell's `Encoding.lean`,
`Cases.lean`, `NOTES.md` or any review of it, nor its issues or pull requests, and ran no command
that lists the log of `main`.

Three things that bear on the answers reached me before the cases were written:

- The system gave me a summary of the repository's state, which listed the titles of the last
  commits of `main`. Two are of this cell: "fix(CU:tax.vat-standard-rate): set apart sales with no
  stated rate" and "fix(CU:tax.vat-standard-rate): read every budget law from 2013".
- While reading Cuba's corporate income tax cell for another review, I read its `NOTES.md`, which
  names a tax of ten per cent on sales and services for cooperatives outside agriculture, and later
  for micro, small and medium companies and local development projects.
- `Local.lean`, which the reading allows, says in its comments which facts the answer turns on, and
  in which years.

## Provisions found

`review.toml` lists them. In short:

- Ley 113/2012 charges a tax on sales (articles 132 to 139) and a tax on services (146 to 151).
  It states two per cent for wholesale by legal persons (137), ten per cent for retail by natural
  persons (138), for retail in convertible pesos by entities (139), for services by natural persons
  (149), for services by entities to the population in convertible pesos (150) and for catering
  (151). It states no rate for retail goods or services in Cuban pesos by entities. Its transitory
  provisions apply the taxes gradually and keep the Minister's earlier rules meanwhile.
- Decreto-Ley 21/2020, from 2021, repeals articles 137, 139 and 151 and rewords 133, 138, 149 and
  150, the last to ten per cent on all services by entities to the population.
- The budget law of each year, 2013 to 2026. Until 2020 retail sales in Cuban pesos are taxed at
  rates the Minister sets, with ten per cent in convertible pesos for four named groups, ten per
  cent for cooperatives outside agriculture, twenty-five per cent for catering by the commerce and
  catering groups from 2017 to 2020, and two per cent on wholesale from 2015, from 2016 only on
  goods going at once to final consumption. From 2021 legal persons pay ten per cent on retail
  sales and services to the population, and from 2022 and 2023 the same rate is named for
  associations, and for small and medium companies on all their sales and services. From 2026 it
  is named for local development projects. The sales through digital channels of 2022 and 2023
  take a rate the Minister sets, up to ten per cent.
- In 2013 sales tax does not apply to wholesale or to retail goods sold by entities in convertible
  pesos (Ley 114, first special provision), and in 2014 not to wholesale (Ley 117).
- Exemptions, a five per cent rate on the telephone company's services and the exemption of a new
  self-employed worker's first months concern supplies or persons that the question's standard sale
  leaves out, or that `Local` does not tell apart.

## Cases

I wrote 38 cases from the text alone and committed them before I opened the cell's files. I checked
that they build against a stand-in for the cell that always answers that a fact is missing: the only
errors were the cases that expect a rate. Against the cell all 38 hold. They cover:

- the standard sale, a company's retail goods in Cuban pesos, in 2013, 2014, 2015, 2017, 2020,
  2021, 2024 and 2026, with the change of 1 January 2021;
- a company's service in Cuban pesos, its sales in convertible pesos in 2013, catering, and sales
  through digital channels;
- the four groups that sell in convertible pesos, and the commerce and catering groups' catering on
  the first and last days of their twenty-five per cent;
- wholesale in 2013, 2014, 2015, 2018, 2021 and 2025;
- natural persons, the simplified regime, cooperatives, associations, small companies and local
  development projects.

Where a case could rest on either of two readings of the text, I wrote none: the rate of a natural
person or a company's catering in Cuban pesos while the budget law lets the minister set rates,
wholesale that is not for immediate consumption from 2016 to 2020, convertible pesos sales of
entities outside the four groups from 2014, sales in freely convertible currency in 2025 and 2026,
and the simplified regime in 2023 and 2024.

The mutation check, run as it is by default, made 8 changes of the 140 places it found in the
encoding, all to conditions of exceptions, and the cell's cases and these caught all 8. The other
places were not changed.

## Mismatches

None.

## Citations

The encoding's 118 citations each quote words that are in their snapshot, compared by script. I read
each quote with the name it has and the branches and versions that I sampled, and found none that
does not support what rests on it. I did not read every one of the encoding's branches line by line.

## Classes

The classes that my own searches found, with the answer and the cell's branch:

- A legal person of no other kind, retail in Cuban pesos: the minister's rates until 2020,
  `rate-of-the-minister`, then ten per cent, `general-rate`; from 2027 no budget law is held,
  `year-without-budget-law`.
- Its services in Cuban pesos: no stated rate until 2016, `no-rate-in-the-text`; the minister's from
  2017; ten per cent from 2021.
- Natural persons: ten per cent, `rate-in-ley-113` until 2020 and `general-rate` after; where the
  budget law lets the minister set the rates of the same sales, `rate-in-ley-113-or-of-the-minister`.
- The simplified regime: a quota and no rate, `simplified-regime`, until 17 September 2024.
- Cooperatives outside agriculture: ten per cent, `cooperative`, then `general-rate`; on wholesale
  from 2013 to 2015 two rules speak, `cooperative-two-rules`.
- Associations from 2022, small companies from 2022 and local development projects from 2026: ten
  per cent, `general-rate`.
- Goods sold wholesale: not taxed in 2013 and 2014, `not-applied-in-the-year`; two per cent from
  2015, from 2016 by companies for immediate consumption, `wholesale`, and otherwise left open,
  `wholesale-other-sale`; from 2021 no stated rate, `not-to-the-population`, save for the sellers
  taxed on all their sales.
- Retail goods in convertible pesos in 2013: not taxed, `not-applied-in-the-year`.
- Sales in convertible pesos from 2014 to 2020 by the four named groups: ten per cent,
  `convertible-pesos`; by other entities, left open, `convertible-pesos-other-seller`.
- Catering: ten per cent under article 151 until 2020, and twenty-five per cent for the commerce and
  catering groups from 2017, `catering-of-commerce-groups`.
- Sales through digital channels in 2022 and 2023: the minister's rate, `digital-channels`.
- Sales in freely convertible currency in 2025 and 2026: the minister's, `foreign-currency`, or two
  rules for a seller with an article of its own, `foreign-currency-two-rules`.

I found no class of the question that has no branch. Reduced rates and exemptions, such as the five
per cent on the telephone company's services, the exonerations of basic goods, the benefits of
Ley 118/2014 for foreign investment and the exemption of a new self-employed worker's first months,
are outside the question by the topic's module; the cell's notes list them.

## Not checked

- The minister's resolutions on rates, which the mirror does not hold.
- The quotes against the Gazette's PDFs; I compared them with the mirror's text.
- The mutation check's places beyond the 8 it changed by default.
- Whether any norm that does not name these articles changed them.

My blind list of provisions also named the wording of 18 September 2024 of the special provision on a
new self-employed worker, which is a marker of its repeal and holds no words. The review check
rejects a marker, so I took it out of the list.
