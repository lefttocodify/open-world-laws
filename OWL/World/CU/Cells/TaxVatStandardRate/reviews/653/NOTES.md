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

I wrote 38 cases from the text alone. I checked that they build against a stand-in for the cell
that always answers that a fact is missing: the only errors were the cases that expect a rate.
