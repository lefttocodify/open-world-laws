# Cuba's residence for naturalisation: review 625

A cross-read, for issue 625, from an account that did not write the cell. The cell is read with
Claude Sonnet 5.6. The blind provisions and cases were written before the review job assigned the
issue.

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, the text
pin and the texts in the mirror. Not the cell's `Encoding.lean`, `Cases.lean` or `NOTES.md`, no
earlier review folder, and no log, issue or pull request of the cell.

The reader had not read an earlier revision of this cell. Before this reading, a status snapshot
had shown the reader the title of an old commit of the cell, which says «encode five years».

## Provisions found

The Constitution of 1976 under the numbers of 1976:

- articles 28 and 30, from 13 July 1992: citizenship by naturalisation, and who has it;
- article 31: neither marriage nor its end affects citizenship.

The Decreto 358 of 1944:

- article 8, as it stands from 23 January 1961: a) five years of continuous residence; b)
  marriage to a Cuban, with a child or two years of residence; c) service in the armed struggle,
  or citizenship granted by the Council of Ministers; d) to f) claims from 1901; g) born abroad
  to a parent naturalised during the childhood;
- articles 9 to 12: the steps for a), b) and c);
- the first transitional and final provision: a foreign woman married to a Cuban before 10
  October 1940.

The Constitution of 2019: articles 33, 35 and 128 m), from 10 April 2019.

Ley 172/2024, from 1 November 2026:

- article 2: who is a citizen by naturalisation;
- article 36: five years as a permanent resident; two for the spouse, mother or father of a Cuban
  by birth; a naturalised parent may ask for a minor child;
- article 37: a minor adopted abroad, the parents having resided two years;
- article 38: the papers, which also name a de facto union;
- article 40: the cases that the President decides, without some of the requirements;
- the third and fourth final provisions: the repeal and the first day.

## Points left open

The words allow more than one answer, so no case pins one:

- whether a partner in a registered union with a Cuban by birth has two years under Ley 172:
  article 36.1 c) names the spouse, and article 38.1 g) speaks of a certificate of union for the
  cases of that paragraph;
- the same partner between 27 September 2022 and 31 October 2026, under article 8 b) of Decreto
  358, which speaks of marriage;
- the period of a class that the texts give no period: none, no rule or a gap. The cases only say
  that it is not five years, or not two;
- the period of a minor under articles 36.2 and 37 of Ley 172;
- the period of a case of article 40, which the President may approve without the residence.

The first day of Ley 172, 1 November 2026, is counted from its own clause (SOURCES.md): no
official text states the day. The cases on 31 October and 1 November rest on it.

## Cases

38 cases were written from the text alone: the standard applicant on the first day, around the
Constitution of 2019, around Ley 172 and today; the spouse, the parent and the classes of the
earlier texts; and the day before the cell starts.
One case, `r625_after_partner_law`, was written after reading the encoding: the partner of a Cuban
by birth has two years from 1 November 2026. The reader's search had missed the provision that
settles it, the thirty-sixth final provision of the Código de las Familias, so this reading had
left the point open. All 39 cases in `Cases.lean` hold.

## Mismatches

None.

## Citations

Each of the cell's 20 citations quotes words that are in its snapshot at the pin, compared by
script. Each supports the part of the rule that rests on it.

## Classes

Until 31 October 2026:

- any other applicant: five years; `continuous-residence`;
- husband or wife of a Cuban, no child of the marriage: two years; `spouse-of-a-cuban`;
- the same with a child of the marriage: no written period; `child-of-the-marriage`;
- a foreign woman married to a Cuban before 10 October 1940: a gap;
  `married-before-october-1940`;
- born abroad to a parent naturalised during the childhood, a minor or of age: a gap;
  `child-of-a-naturalised-parent`;
- one whom an organ of the State makes or recognises as a citizen: no written period;
  `state-decides`;
- the registered partner of a Cuban, from 27 September 2022: left to a person;
  `registered-partner`;
- those of article 8 c), number 1, and d) to f), on claims and states of 1901 or before: no
  branch. The cell's notes say that no new applicant could meet them. A person born before 1899
  who never asked for the paper of article 8 d) or e) would be over 93 on the first day of the
  cell. The reader does not take this as a class that a case could turn on.

From 1 November 2026:

- any other applicant: five years as a permanent resident; `permanent-residence`;
- spouse, mother or father of a Cuban by birth: two years; `spouse-or-parent`;
- registered partner of a Cuban by birth: two years; `registered-partner`;
- a minor adopted abroad: left to a person, the two years being the parents'; `adopted-minor`;
- a minor child of a naturalised citizen: left to a person; `minor-child`;
- a case of article 40: no written period; `president-decides`.

## Mutants

`owl review --mutants` found 23 places to change and tried 8. A case noticed each.

## After reading the encoding

Two points for a maintainer to judge. Neither is recorded as a fault, since the cell picks no
reading and says why.

- The child of a naturalised parent is left as a gap. Article 8 g) of the Decreto 358 asks no
  period, and article 16, as first published, asked only that the applicant live habitually in
  Cuba. SOURCES.md says that the change of 1944 that the mirror lacks is to item 4 of article 16,
  on the birth certificate. On that, `noRule` could be argued, as the cell answers the other
  classes that the decree gives no period.
- The women married before 10 October 1940 are left as a gap, on the ground that no list of
  changes settles that the provision was still in force. The same limit of search holds for
  article 8, which the cell applies.

## Not checked

- The quotes were compared with the mirror's text, not with the Gazette's files or the scans of
  the Decreto 358.
- The cell's searches were not run again in full.
- The two articles that the cell's notes quote on the Decreto 358 were not read.
- The Decreto 1815/1944, the Ley 51 of 1985 and rules below the law are not in the mirror.
