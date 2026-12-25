# Cuba's structure of the legislature: review 645

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, and the
texts below at the pin. The comments of `Local.lean` and of `cell.toml` name the classes the cell
has and the provisions it rests on, so the cases are not blind to those. A `git status` listing in
my session showed the titles of two commits on main for this cell, "leave open when the division
counts" and "name the missing municipalities". I have not read this cell before, and opened no
earlier review folder or branch, no pull request and no issue of it but the assignment. In other
readings I read provisions of the 2019 Constitution on the National Assembly.

## Provisions found

- Constitution of 2019: articles 102 and 103 (one Assembly), 104 and 209 (the law sets the number
  of deputies, by inhabitants), 105 (five years, which the Assembly may extend), 210 (vacant
  seats) and the first special provision (the deputies of the IX Legislatura).
- Law 72 of 1992: articles 11 (five years), 14 (one deputy for each 20,000 inhabitants of a
  municipality or fraction above 10,000, and two where it has 30,000 or fewer), 125 and 153.
- The Assembly's rules of 1996, article 3 (five years and its extension).
- Law 127 of 2019: articles 12 (five years), 21 (one for each 30,000 or fraction above 15,000, and
  two where 45,000 or fewer), 211 and 232 (vacant seats).
- Law 131 of 2019: articles 8, 9 and 55.

I found in the mirror no act that states the number of deputies of any legislature.

## Cases

18 cases, written from the text and `Local.lean` alone, type-checked against a stand-in cell and
committed before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. All 18 hold.
They cover the single chamber, the five years on each side of each version, that no number of
seats is fixed, the IX Legislatura, an extended period and a seat filled later. No case states how
long a deputy serves who was elected to a seat left vacant: the texts give the legislature five
years and do not say it in words for that deputy. The mutation check changed eight of the 16
places it found, and the cases caught all eight.

## Mismatches

None.

## Citations

The quotes of the cell's 28 citations are in their snapshots. I read them against the branches and
found each to support what rests on it.

## Classes

- A deputy in the ordinary case: five years, no number of seats, one chamber, by the general branch
  `asamblea-nacional`.
- The IX Legislatura: `ninth-legislature` from 13 July 2019, with the general answer before that.
- An Assembly that has extended its period: `extended-period`, the term left to a person.
- A deputy elected to a seat left unfilled or vacant: `vacant-seat`, the term left to a person, as
  my own reading also left it open.
- Deputies who are in more than one of these: the first branch that applies, with the blockers of
  the others in its term.
- No provision found gives any other deputy another term or the legislature another chamber.

## Not checked

The mirror does not hold the lists of the municipalities of ten provinces, their inhabitants, or
Law 37 of 1982 on how a deputy leaves office. The texts of 1992 and 1996 are transcriptions of
scans, which I did not compare with the page images. I did not compare the 2019 Constitution with
the edition of November 2025, which the mirror does not hold.
