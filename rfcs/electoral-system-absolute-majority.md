# A formula for a majority that no second round replaces

This proposes one more formula, `absoluteMajority`, for the topic `gov.elections.electoral-system`. Nothing else in the answer changes. It is written as version 2, and "The version", below, gives the case for adding it to version 1 instead. It follows the question in [issue 509](https://github.com/lefttocodify/open-world-laws/issues/509).

## The problem

Version 1 has two formulas for candidates who are elected by a count of single votes:

- `plurality`: the candidates with the most votes win;
- `twoRound`: a candidate with a majority wins, or else a second round decides.

Some laws fit neither. They elect a candidate only with a majority, so the most votes are not enough. For a seat that nobody wins, they order no second round that decides it: the seat stays unfilled, or a body decides what follows. A cell for such a law has no formula to write. Since `formula` is not an outcome of its own, the whole of `parts` is then undetermined, and the number of seats, the magnitude and the threshold are lost with it.

## The laws that need it

### Cuba

The text mirror holds both electoral laws, at commit `4c36870364f669df022fbe1927048ae0d182fcb3`.

| | Ley 72/1992 (`go-1992-ex9-ley-72`), 2 November 1992 to 12 July 2019 | Ley 127/2019 (`goc-2019-735-o60`), from 13 July 2019 |
| --- | --- | --- |
| Who is elected | Article 124: the candidates who «hayan obtenido más de la mitad del número de votos válidos emitidos en el Municipio o en el Distrito Electoral» | Article 208: the candidate who «haya obtenido más de la mitad del número de votos válidos emitidos en el municipio o Distrito Electoral» |
| A seat left unfilled | Article 125: «se concede al Consejo de Estado las facultades siguientes»: to leave it vacant until the next general elections, to have the municipal assembly elect the deputy, or «convocar nuevas elecciones» | Article 211.1: the same three powers, the last one «convocar a nuevas elecciones para cubrir la vacante» |
| Candidates | Article 92: «igual número de candidatos» as seats | Article 192: «igual número de candidatos a diputado que aquellos que les corresponde elegir al municipio» |
| Seats for each municipality | Two at least, by the proportions of article 14 | Two at least, by those of article 21 |

Both laws do order a second round for the delegates to the municipal assemblies, in articles 120 and 121 of the first and articles 129 to 131 of the second. Article 204 of the Ley 127 applies the rules on delegates to the deputies «en lo atinente». Cuba's cell for this topic, in [pull request 514](https://github.com/lefttocodify/open-world-laws/pull/514), reads article 211 as the deputies' own rule, and leaves the other reading to a person.

### Vietnam

The Law on Election of Deputies to the National Assembly and Deputies to People's Councils, No. 85/2015/QH13, was read in the English text that the Vietnam News Agency publishes ([VietnamPlus](https://en.vietnamplus.vn/law-on-election-of-deputies-to-the-national-assembly-and-deputies-to-peoples-councils-post336961.vnp), [archived copy](https://web.archive.org/web/20260411235836/https://en.vietnamplus.vn/law-on-election-of-deputies-to-the-national-assembly-and-deputies-to-peoples-councils-post336961.vnp)).

- Article 78.2: "An elected candidate is a candidate who polls more than half of total valid votes."
- Article 78.3: where more candidates than seats pass that mark, "the elected ones are those who poll more votes than others".
- Article 79.1: where fewer deputies are elected than the constituency has seats, the National Election Council is asked "to consider and decide on a by-election in such constituency".
- Article 79.3: in that by-election too, the elected candidates are "those who poll more than half of total valid votes and more votes than others". If seats are still unfilled after it, "no second by-election shall be organized".

A body decides whether there is a further vote, a majority is still needed in it, and a seat may stay unfilled at the end. Article 57.6 asks for at least two more candidates than seats in each constituency, so the formula does not depend on Cuba's rule on the number of candidates.

This text is a translation of the law as passed in 2015. The Law No. 83/2025/QH15 amended it, and its text was not read, so this shows what the law of 2015 said and not what applies today. The text mirror holds no text of Vietnam, and this proposal settles nothing about a cell for it.

### Other laws looked at

- Spain: its merged cell for this topic uses `proportional` and `plurality`, from texts in the mirror. It does not need the new formula.
- China: article 45 of its electoral law was read in the unofficial translation of the 2020 text on [Wikisource](https://en.wikisource.org/wiki/Electoral_Law_of_the_National_People%27s_Congress_and_Local_People%27s_Congresses_of_the_People%27s_Republic_of_China_(2020)). It asks for more than half of the votes, and otherwise "another election shall be held to make up the difference". In that vote it treats two cases apart, which test the line between the formulas:
  - for a congress at the county or township level, those with more votes than the others are elected, with one third of the votes cast at least;
  - for deputies whom a people's congress elects to the next higher one, a majority of all the deputies is needed again.
- Laos: article 34 of its law on the election of the National Assembly, in a [draft translation of December 2006](https://aceproject.org/ero-en/regions/asia/LA/Lao-People2019s-Democratic-Republic-Law-on/at_download/file), elects those with "the highest number of votes", which is `plurality`: it does not need the new formula. Later changes were not looked for.

## The formula

`absoluteMajority`: a candidate is elected only with a majority, in the first vote and in any later one that the law itself orders. A seat that nobody wins may stay unfilled, or a body decides what follows.

It has no fields. These questions, asked in this order, tell the three formulas apart:

1. Are the most votes enough in the first vote, whatever their share? If so, the formula is `plurality`.
2. If not, does the law ask for a majority in the first vote? If it asks for less, such as 40 per cent, none of the three fits.
3. If it asks for a majority, does the law itself order a second round, among candidates of the first vote, that decides the seat? A round decides the seat where less than a majority is enough in it, or where only two candidates stand for the seat and the majority is of the votes they share, so that one of them has it but for a tie. If so, the formula is `twoRound`.
4. If not, is a majority needed in every vote that the law itself orders for the seat? If so, or if it orders no later vote, the formula is `absoluteMajority`. If not, none of the three fits.

A law that none of the three fits keeps a `human` blocker, as Cuba's cell has now.

A later vote that the law orders is then one of these:

| The later vote | Formula |
| --- | --- |
| Among candidates of the first, and less than a majority is enough, or only two stand for the seat | `twoRound` |
| Among candidates of the first, and a majority is needed again, so that the seat may stay unfilled | `absoluteMajority` |
| A wholly new election, with new candidates, in which a majority is needed again | `absoluteMajority`, since the same rule is applied afresh |
| A wholly new election, with new candidates, in which less than a majority is enough | None of the three: no second round decides, and a majority is not always needed |

By this test, the first case of China's article 45 is `twoRound` and the second is `absoluteMajority`.

These points settle the cases near the line:

- **A body that may call a new vote.** Where the law only lets a body call one, or gives it that among other choices, that vote does not follow by law. It does not count in questions 3 and 4, so the formula is `absoluteMajority`.
- **What counts as a majority.** More than half of the votes, whichever votes the law counts: valid votes, votes cast or registered voters. The citation shows which. A lower share is not a majority, as question 2 says.
- **Several seats in one district.** The formula is applied to each candidate, and `magnitude` gives the number of seats. Where more candidates than seats have a majority, and the law elects those among them with the most votes, the formula is still `absoluteMajority`, since the majority is needed first.
- **As many candidates as seats.** The formula is the same, whatever the number of candidates. The answer has no field for that number, and the cell gives it in its notes.
- **The threshold.** `threshold` is `none`, citing the provision that sets the formula, as for every formula that is not proportional. The majority belongs to the formula and is not a threshold for lists.
- **A seat filled in another way**, such as by a local assembly, is a class with a branch of its own where the text gives it a different answer.
- **A minimum turnout** for the election to be valid is left out, as it is for the other formulas.

## The full definition

- **Question**: by what electoral system is the lower or only chamber of the legislature elected? Unchanged.
- **Standard facts**: none, `NoFacts`. The election is a general election of the lower or only chamber of this tier's legislature. Unchanged.
- **Answer**: `parts`, the parts of the chamber that are elected one way, compared as a set. A chamber elected all one way has one part. A `Part` gives how many seats it fills, as an outcome of Core's `Size`; its `Formula`; the number of seats each district elects, its `magnitude`, as an outcome of a `Size`; and the `threshold` a list must reach to take part in sharing out the seats, as a share of the votes counted in the nation or in each district, or `none`. Unchanged.
- **Formulas**:
  - `plurality`: the candidates with the most votes win, whatever their share;
  - `twoRound`: a candidate with a majority wins, or else a second round that the law orders, among candidates of the first, decides the seat;
  - `absoluteMajority`, new: a candidate wins only with a majority, in every vote that the law orders, and a seat that nobody wins may stay unfilled;
  - `preferential`: ranked votes are transferred until a candidate has a majority;
  - `proportional`: seats are shared among lists in proportion to their votes, by an `Allocation` such as the d'Hondt method;
  - `transferable`: the single transferable vote.
- **Silence**: where no text says how the chamber is elected, `parts` is `noRule`. Where a part's formula is not proportional, or the text sets no threshold, `threshold` is `none`, citing the provision that sets the formula. Where the text leaves the threshold to a body, `threshold` is `delegated` to it, and the bounds the text sets, if any, are left out. Unchanged.
- **Checklist**: none. Unchanged.
- **Left out**: what version 1 leaves out, which is how the parts of a mixed system are linked, district boundaries and the apportionment of seats, the ballot, ways around a threshold, the bounds within which a body fixes a threshold, and the election of an upper chamber or of the head of state. It also leaves out what follows for a seat that no candidate wins under `absoluteMajority`, the number of candidates, and any minimum turnout.

In Lean, the type `Formula` becomes:

```lean
/-- How a part of the chamber is elected. -/
inductive Formula where
  /-- The candidates with the most votes win, whatever their share. -/
  | plurality
  /-- A candidate with a majority wins, or else a second round that the law orders, among
  candidates of the first, decides the seat: less than a majority is enough in it, or only two
  candidates stand for the seat. -/
  | twoRound
  /-- A candidate wins only with a majority, in the first vote and in any later one that the law
  itself orders. A seat that nobody wins may stay unfilled, or a body decides what follows. -/
  | absoluteMajority
  /-- Ranked votes are transferred until a candidate has a majority. -/
  | preferential
  /-- Seats are shared among lists in proportion to their votes. -/
  | proportional (allocation : Allocation)
  /-- The single transferable vote. -/
  | transferable
  deriving DecidableEq, Repr
```

The comments on `plurality` and `twoRound` now draw the line with the new formula. `Allocation`, `Scope`, `Threshold`, `Part`, `Answer` and the instances of `HasBlockers` and `Same` stay as in version 1. Core does not change.

## What it means for the cells

- **Spain and Zedland** keep their answers. Neither has a part elected by a majority, so the clearer comments change nothing for them.
- **Cuba**'s cell, merged in pull request 514, is undetermined in every version, because version 1 has no form for its formula. With the new formula, an amendment can write one part for the seats the voters fill, with the formula `absoluteMajority` and the threshold `none`. The number of seats stays undetermined, since it turns on the municipalities and their inhabitants. The cell's other branches, and what it says of the magnitude, are for that amendment to settle.
- **The version.** The definition is the same either way, and the decision can settle which it is. In review, a maintainer leans towards version 1.
  - **Add it to version 1**, while the topic is provisional: `GOVERNANCE.md` says that a provisional topic's definition may still change. No merged cell changes its answer, and none has to migrate. Against it, the definition changes under cells that were written and read on the old one, and a cell that says "version 1 has no formula for it" would no longer be true until it is amended.
  - **Make it version 2**: each cell keeps the definition it was written on until maintainers migrate the topic's cells in one pull request. For Spain and Zedland that changes the module they import and `topic_version`, and no answer. Against it, a migration adds a revision that starts at L1, for a formula those cells do not use, and it affects a cross-read under way, such as the one that [issue 195](https://github.com/lefttocodify/open-world-laws/issues/195) records for Spain.

## Alternatives set aside

- **Leave version 1 as it is.** A cell can say in a `human` blocker that the law gives an answer the topic has no form for. That is honest, but it reads in a comparison like a doubt about the law, and loses the parts that the law does settle.
- **Read `twoRound` widely.** A query for laws with a second round that decides would then return laws that order none, or whose later vote can leave the seat unfilled.
- **Read `plurality` widely.** A candidate with the most votes and less than half would count as elected, which these laws deny.
- **A field for what follows**, such as `absoluteMajority (unfilled : …)`. Cuba's laws give a body three choices, and Vietnam's lets a body decide on one more vote. That is a procedure, which a value of a formula has no room for, and two cells with the same formula would no longer compare as equal. If more laws show a need, a later version can ask it as a part of its own.
- **`other (name : String)`**, as `Allocation` has. It would take any formula, but two cells could name the same system differently and would not line up.
- **Make `formula` an outcome.** A cell could then keep the seats and the magnitude while the formula is undetermined. It would help with other laws too, but it changes every cell's answer in form and still gives this system no name.
- **Other names.** `majority` alone does not set it apart from `twoRound`, whose first round also asks for one. `majorityOnly` would do too.
