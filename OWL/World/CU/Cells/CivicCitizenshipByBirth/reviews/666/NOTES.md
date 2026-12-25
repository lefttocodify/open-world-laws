# Cuba's citizenship by birth: review 666

## Read before the cases

I read the topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`,
`texts-pin.toml` and the texts of the mirror at the pinned commit. I had not read an earlier
revision of the cell. I did not open the cell's `Encoding.lean`, `Cases.lean`, `NOTES.md` or any
review of it, nor its branches, issues or pull requests, and ran no command that lists the log of
`main`.

`cell.toml` and `Local.lean`, which the reading allows, name in their comments the texts the cell
rests on and the families it treats apart, with some of their answers.

## Provisions found

`review.toml` lists them. In short:

- The Constitution of 1976, article 29, as reformed in 1992: born on the territory, save children
  of foreigners in the service of their government or of an international organisation, with
  requirements by law for children of non-permanent residents; born abroad to a Cuban parent on an
  official mission, or to a Cuban parent after the law's formalities; and born abroad to a parent
  born in Cuba who lost the citizenship, if claimed.
- The Constitution of 2019, article 34, the same from 10 April 2019, save that the parent who lost
  it must have been Cuban by birth.
- Decreto 358/1944, articles 3 and 5: born abroad to a Cuban parent, on settling in Cuba.
- Ley 51/1985 and Resolución 249/2015: the civil registry records births and citizenship, abroad at
  the consulates.
- Decreto-Ley 352/2017, from 2018: the right of a child born abroad is limited only by its causes,
  among them acts against the foundations of the State, on which the file is closed.
- Ley 172/2024, from 1 November 2026: born on the territory and registered, with a regular stay of
  the parents and 180 days for non-residents; born abroad and registered, with a parent born in
  Cuba. It repeals Decreto-Ley 352 and Decreto 358.

## Cases

I wrote 27 cases from the text alone and committed them before I opened the cell's files, as commit
858258e9. I checked that they build against a stand-in for the cell that always answers that a fact
is missing: the only errors were the cases that expect an answer. Against the cell 21 hold and 6
fail. I withdrew the 6, so `Cases.lean` holds 21, and this review is one commit, since a commit with
the failing cases does not build.

The cases that stay cover: the child born abroad from 1 January 2018, on both sides of 10 April 2019
and 1 November 2026; birth in Cuba on the first day, in 2019 and under the law of 2024; the children
of foreigners in a service; non-residents under the law of 2024; official missions; a parent who
lost the citizenship, before 2026; and the archived applications of Decreto-Ley 352, on its first
and last days and the days around them.

The mutation check, run as it is by default, made 8 changes of the 21 places it found, and the
cell's cases and these caught all 8. The other places were not changed.

## Mismatches

All six are withdrawn, and `review.toml` records each. None is a fault of the cell.

- Four cases said that a child born abroad to a Cuban parent was a citizen by birth before 2018. I
  had listed article 3 b) of Decreto 358, which asks the child to settle in Cuba, and still pinned
  the answer. The text does not say whether settling is one of the formalities of article 29 c) of
  the Constitution of 1976, so the cell leaves it to a person, which I hold right.
- Two cases said that birth in Cuba gave the child of non-permanent residents something before the
  law of 2024. Both Constitutions leave the requirements to the law and no text held set any, so
  whether the child was a citizen without them is open, as the cell says.

## Citations

The encoding's 28 citations each quote words that are in their snapshots, compared by script, and I
read each and found none that does not support what rests on it.

## Classes

The classes that my own searches found, with the answer and the cell's branch:

- Born in Cuba to foreigners in the service of their government or of an international
  organisation: birth gives nothing, `foreign-service`.
- Born in Cuba to foreigners who are not permanent residents: left to a person until 31 October
  2026, `non-permanent-residents`; from 1 November 2026 conditional, in the general answer.
- Born abroad to a Cuban on an official mission: a citizen; a branch of its own until 2017,
  `official-mission`, and the general answer after.
- Born abroad to a parent born in Cuba who lost the citizenship: left open until 31 October 2026,
  and from then no citizen by birth, `former-citizen-parent`.
- Born abroad where the child, the Cuban parent or the representative acted against the foundations
  of the State, from 2018 to 31 October 2026: no citizenship follows, `archived-application`.
- Any other child born abroad to a Cuban parent: left to a person until 2017 and a citizen from
  2018, in the general answer of each version.
- Children of Cubans born abroad, children born out of wedlock, adopted children, foundlings and
  children who would otherwise have no nationality are outside the question, by the topic's module.

I found no class of the question that has no branch.

## Points for a person

- From 1 November 2026 the cell answers that the child of a parent who lost the citizenship is no
  citizen by birth, though article 2.2 e) of Ley 172/2024 names those who claim it among the citizens
  by birth. It reads article 34, a claim by the person once of age after three years of residence, as
  no citizenship from birth in the topic's sense, and its notes say that the other reading was not
  taken. I hold this a reading of the topic more than of the law, and pinned no case on it after
  2026.

## Not checked

- The Decreto 504 of 1938 and the regulation of 1985 of the civil registry, which the mirror does
  not hold.
- Changes to Decreto 358 that `SOURCES.md` says were not searched for in every year.
- The quotes against the Gazette's PDFs; I compared them with the mirror's text.
- The mutation check's places beyond the 8 it changed by default.
