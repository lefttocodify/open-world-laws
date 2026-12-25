# Cuba's corporate income tax rate: review 638

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, and the
texts below at the pin. The comments of `Local.lean` state the classes the cell has, the articles
they rest on and parts of its answers, so the cases are not blind to those. A `git status` listing
in my session showed the title of one commit on main for this cell, "read every budget law from
2013". I have not read this cell before, and opened no earlier review folder, no pull request and
no issue of it but the assignment. The cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were
opened after the blind cases were committed (2fafbfab, then squashed into this review's one
commit, because three of them failed).

## Provisions found

- Law 113 of 2012: articles 6, 70, 73 and 97 (who pays; up to thirty-five per cent, and up to
  fifty for natural resources), 98 (four per cent), 101 (exempt bodies), 105 and 369 to 372
  (farm producers), 106 and 108 (cooperatives outside farming, per member), 109, 111 and annex 1
  (tax on gross income), the second final provision.
- Law 118 of 2014: articles 36, 43 and 44 and the first transitional provision.
- The budget laws of 2013 to 2026: the general rate of 2013 (Law 114 article 52) and of 2019 to
  2026, their exonerations of farm cooperatives and, for 2023 and 2024, the ends of the
  exoneration of new small companies.

My search missed the general rate of 2014 to 2018 (Law 117 article 59, Law 119 article 72, Law
120 article 78, Law 122 article 81, Law 125 article 79): it read only sentences that name the tax,
and those say "este impuesto". Each sets thirty-five per cent, as the cell has it. I did not find
in the mirror the provision that granted the exoneration of new small companies, only the two that
end it, nor Law 77 of 1995 on foreign investment.

## Cases

39 cases, written from the text and `Local.lean` alone, and type-checked against a stand-in cell
before they were committed. 36 hold; three were wrong and are withdrawn. They cover the general
rate of 2013 and of 2019 to 2027, natural resources, the exempt bodies, foreign companies with no
establishment, joint ventures before and after Law 118, their first eight years, the benefits of
the earlier law, gross income, new small companies, cooperatives outside farming, farm
cooperatives of each kind, credit and services cooperatives and state farms. A year with no
budget law is asserted to give no rate, and an exemption or exoneration only to give no rate
above zero. `new_small_2023` and `new_small_2024` rest on what `Local.lean` says the kind is.
The mutation check changed eight of the 238 places it found: the cases caught the four changes
that build, and the other four do not build.

## Mismatches

- `r638_general_2014_not_fixed`, withdrawn: Law 117 article 59 sets thirty-five per cent for 2014.
- `r638_general_2018_not_fixed`, withdrawn: Law 125 article 79 sets thirty-five per cent for 2018.
- `r638_other_credit_coop_2015`, withdrawn: Law 119 article 72 sets thirty-five per cent for 2015,
  and article 371 of Law 113 sends this cooperative to the general rate.

## Citations

The quotes of the cell's 92 citations are in their snapshots; two are rows of a table, parted by a
tab. I read them against the branches of the rule and found each to support what rests on it.

## Classes

- Ordinary companies: `general-rate`, 35 per cent, 2013 to 2026; `year-without-budget-law` from
  2027.
- Natural resources: `natural-resources`, and for joint ventures within `international-association`.
- The bodies of Law 113 article 101: `exempt`.
- Companies with benefits of the earlier law on foreign investment: `earlier-foreign-investment`.
- Joint ventures and associations: `international-association`, 15 per cent, and
  `new-international-association` in their first eight years.
- Contracts of Law 118 article 43.1, wholly foreign companies (article 44), local development
  projects, credit and services cooperatives with half or less from farming (from 2014) and state
  farms with half or less: the general rate.
- Foreign companies with no establishment: `no-establishment`, 4 per cent.
- Companies taxed on gross income: `gross-income`, left to a person.
- New small companies: `new-small-company`, to the end of 2023.
- Cooperatives outside farming: `non-agricultural-cooperative`, left to a person.
- Farm cooperatives: `agricultural-cooperative` (left to a person),
  `cooperative-with-other-income` (17.5 per cent), `exonerated-agricultural-cooperative` (2013 and
  2014) and `exonerated-cooperative-unit` (2015 to 2025).
- Credit and services cooperatives: `credit-and-services-cooperative`.
- State farms: `state-farm`, 17.5 per cent.
- Private companies in agriculture: the general rate, a choice the cell's notes state with the
  reading not taken.
- Banks other than the central bank, insurers and small companies: no provision found gives them
  another rate.

The income from sugar cane that the laws of 2022 to 2024 leave untaxed turns on the kind of income,
which the topic leaves out; the cell's notes name it.

## Not checked

The decisions of the Council of Ministers on natural resources, the laws on foreign investment
before Law 118, the provision that granted the exoneration of new small companies and Decree 316
are not in the mirror. The quotes were compared with the mirror's text and not with the Gazette's
PDFs. I did not compare each row of annex 1, which no determined answer rests on.
