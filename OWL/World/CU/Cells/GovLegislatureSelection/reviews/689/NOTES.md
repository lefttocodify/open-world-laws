# Cuba's selection of the legislature: review 689

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `texts-pin.toml`, `OWL/World/CU/SOURCES.md`, and the texts of the text mirror at the pinned commit `9d1d2dd`.

What had been seen of this cell before the cases:

- The opening comment of `cell.toml` names the provisions the author rests the cell on, and `Local.lean` names four assemblies and the fact of a seat filled by an electoral college. Both are files a reader may open before the cases. The provisions below were then looked for in the texts themselves.
- In an earlier review, of another cell, one search counted the names of actors across every cell's `Encoding.lean`. It printed counts with no file names, and they may have included strings of this cell.
- No earlier revision of this cell had been read, and no log, commit message, issue, pull request, review folder or notes of it.

The cases of Zedland's cell for the same topic were read for the form of a case. They are of invented law.

## Provisions found

The Constitution of 1976 is cited by the ids of the mirror, with the printed number after each.

- `go-1976-es2-constitucion-p3/articulo-68` (70), 1992-07-13: the National Assembly is the only body with constituent and legislative power.
- `.../articulo-69` (71): the Assembly is composed of deputies elected by the free, direct and secret vote of the electors, in the proportion the law sets.
- `.../articulo-140` (136): a deputy needs more than half the valid votes; the law says how other vacancies are filled.
- `goc-2019-406-ex5/articulo-103`, `104`, `209`, `210` and `disposicion-especial-primera`, 2019-04-10: one Assembly, elected by the electors in proportion to population; more than half the valid votes; vacancies as the law says; the deputies of the IX Legislatura stay until their mandate ends.
- `go-1982-ex42-ley-37/articulo-11`, `120`, `121`, `133` and `184`, 1982-09-18: one deputy for each 20,000 inhabitants or fraction over 10,000; the Municipal Assembly elects the deputies; a vacancy is filled as this law says, and the Municipal Assembly elects the deputy who replaces one who has ceased.
- `go-1992-ex9-ley-72/articulo-14`, `22`, `124`, `125` and `153`, and the second and fourth transitional and the final provisions, 1992-11-02: one deputy for each 20,000 inhabitants or fraction over 10,000, and two in a municipality of 30,000 or fewer; election by the electors; a seat left vacant by the election, or during the mandate, may be filled by the Municipal Assembly as an electoral college; the deputies then in office stay until the first elections; the articles of Ley 37 on leaving office stay in force and the rest of Ley 37 is repealed.
- `goc-2019-735-o60/articulo-21`, `208`, `211`, `232`, `235` and the first final provision, 2019-07-13: one deputy for each 30,000 inhabitants or fraction over 15,000, and two in a municipality of 45,000 or fewer; election by the electors; vacancies filled by the delegates of the Municipal Assembly as an electoral college; Ley 72 is repealed.
- `goc-2020-49-ex6/articulo-55`, 2020-01-16: a vacancy of a deputy who has ceased is filled as the Electoral Law says, once the Council of State so decides.

The searches: every provision of every Cuban norm in Spanish at the pin that holds the word `diputado` or `Diputado`, and the articles of Ley 37 on the election of deputies and on leaving office.

Article 159 of Ley 37/1982 is missing from the list. The reading of the leaving-office articles cut each one short, and the last sentence of article 159, on who replaces a recalled deputy, was not read until after the cell was. The case on that class was written without it.

## Cases

Fourteen cases, written from the text alone and committed on the reader's machine, as `a5664137`, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were read. One does not hold, so that commit, which does not build, is squashed into the one that records the review.

They cover the standard question on the first day covered, in 2018, in 2019 before and on the first day of Ley 127, in 2024 and on the day of the reading; the single chamber under each Constitution; the absence of a fixed total; the deputies in office when Ley 72 came into force, with and without a filled vacancy; a deputy elected by a municipal assembly after a recall; a vacancy filled by an electoral college under Ley 72 and under Ley 127; and the IX Legislatura, with and without one.

Before the cell was read, every case was run against a stand-in cell that answers each chamber with a gap. All fourteen type-check and all fourteen fail against it.

Against the cell, thirteen hold and one fails. The one that fails is withdrawn, and the thirteen are in `Cases.lean`. The mutation run made eight changes to the encoding, and a case caught each.

## Mismatches

- `r689_recalled_mixed`, withdrawn. It expected the voters' seats and a seat filled by the municipal assembly. The cell leaves the whole chamber to a person, at `successor`. Article 159 of Ley 37/1982, kept by the fourth transitional provision of Ley 72/1992, has the municipal assembly that recalls a deputy elect another. Article 14 of Ley 72/1992 has the voters elect the deputies, and article 153 has a vacant seat filled by an electoral college if the Consejo de Estado so decides. Neither reading prevails on the words, and under the second no seat is filled by the assembly on its own.

One point to judge, not a fault. The voters' seats are the same under both readings, and the cell's answer does not say that they were elected by the voters: the whole `lower` is undetermined. The topic's answer has no way to say that a second entry may or may not be there, so an entry with its own undetermined number would assert the first reading.

## Citations

The cell's 26 citations quote words that are in their snapshots at the pinned commit, and each supports what rests on it. Two things rest on reading texts together, and the cell's notes say so for both. No article says "a single chamber": articles 70 and 71 of the Constitution of 1976, and articles 103 and 104 of the Constitution of 2019, give the only legislative power to an Assembly made up of deputies. No article says how the deputies of the IX Legislatura were elected: the first special provision keeps them in office, and the law in force at their election is read from the days.

Second readings looked for, and not found to prevail or already left to a person:

- Article 235 of Ley 127/2019 calls the vote that fills a vacant seat direct. Where an electoral college fills it, the delegates vote, and the topic's `direct` is a vote of the voters.
- The reform of 1992 had the voters elect the deputies before Ley 72/1992 did. It elected none of those in office on 2 November 1992, whom the second transitional provision of Ley 72/1992 keeps.
- The cell names the municipal assemblies `.other "Asamblea Municipal"`. `docs/core.md` gives `regions` to the tier below acting through its own bodies, and a municipality is not the tier directly below Cuba, so this is not a departure from it.

## Classes

The topic's module names no class. From the provisions my searches found and those the cell cites:

| Class | Provisions | Answer | Branch |
| --- | --- | --- | --- |
| The standard question | Ley 72 article 14; Ley 127 article 21; Constitution of 2019 article 104 | The voters; the number is undetermined | `asamblea-nacional` |
| The upper chamber, every day | Constitution of 1976 articles 70 and 71; of 2019 articles 103 and 104 | `notApplicable` | every branch |
| A vacant seat filled by an electoral college | Ley 72 articles 125 b) and 153; Ley 127 articles 211.1 b) and 232 | The voters, and the college for those seats | `vacant-seat` |
| The deputies in office on 2 November 1992 | Ley 72 second transitional provision; Ley 37 article 120 | The municipal assemblies, and the college for seats filled since | `deputies-in-office` |
| The successor of a recalled deputy, to 22 September 1999 | Ley 37 article 159; Ley 72 article 153 | Left to a person | `recalled-deputy` |
| The IX Legislatura from 13 July 2019 | Constitution of 2019 first special provision | The voters, counted by Ley 72, and the college for seats it filled | `ninth-legislature` |
| A vacant seat filled by new elections | Ley 72 article 125 c); Ley 127 article 211.1 c) | The voters, as the standard question | `asamblea-nacional` |

No class that my searches found has an answer of its own and no branch.

## Not checked

- No earlier review of this cell was opened.
- The cell's notes record their searches at commit `79e5818`, over 108 norms. The pin now holds 122. I did not repeat each of their searches: mine, for `diputado`, for words for a second chamber and for `Colegio Electoral`, found nothing at the pin that changes an answer. The pin does not hold the Ley No. 1304 of 1976.
- The texts that agents read from scans were not compared with the page images.
- Statements of the notes that no part of the encoding rests on, such as the day the Gazette published Ley 127/2019, were not checked.
