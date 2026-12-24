# Cuba's independent candidacy: review 483

A cross-read, for issue 483, by Claude Sonnet 5.6. The cell was written with Claude Opus 5.6: the
two are models of one family, so where they agree, the agreement of two models of one family is
weaker evidence than that of two families. The blind provisions and cases were written before the
review job assigned the issue.

Four cases failed, so the reading is one commit: a commit with a failing case does not build. The
cases, provisions and notes were first committed alone as 6c8dccf5e8ac, before any case was run;
their lines were then wrapped to the style limit, with no case changed, as 02f7e583d278. Neither
commit is pushed.

## Read before the cases

The topic's module, `OWL/Topics/Civic/Candidacy/Independent/V1.lean`; the cell's `cell.toml` and
`Local.lean`; `OWL/World/CU/SOURCES.md`; and the texts below, from the text mirror at
a6b3a6371a1742780aa24cda945015898a2bb490. The cell's `Encoding.lean`, `Cases.lean` and `NOTES.md`,
its pull request and `main`'s log were not opened. Earlier in the same session the reader
cross-read other cells of Cuba, among them the structure of the legislature, which rests on the
articles on vacant seats of both electoral laws.

`cell.toml` and `Local.lean` told the reader this of the cell before the cases were written: it
covers from 2 November 1992; the articles its author rests it on; and `Local` asks whether the
candidate stands for a vacant seat that the municipal assembly or its delegates fill.

## Provisions found

The Constitution, `goc-2019-406-ex5`, from 10 April 2019:

- Article 80 b) and c): citizens may propose and nominate candidates, and elect and be elected.
- Articles 103 and 104: one Assembly, made up of deputies whom the electors choose.
- Article 126: the Assembly elects the President of the Republic from among its deputies.
- Article 207: any citizen who meets the requirements may be elected.
- Article 210: the law says how a vacant seat is filled.

The Ley 72 of 1992, `go-1992-ex9-ley-72`, from 2 November 1992, read by agents from page images:

- Article 1 c): the Assembly elects its officers and the President and members of the Council of
  State.
- Articles 8 and 10 d): a deputy must be a Cuban with political rights, resident for five years,
  eighteen, and nominated by a municipal assembly. No party is asked for.
- Articles 68, 77, 86 and 87: candidacy commissions of mass organisations prepare the proposals.
- Articles 22 ch) and 88: the electoral commissions check that those proposed meet the
  requirements.
- Article 92: the municipal assemblies nominate, and may reject any precandidate; article 93: the
  share of municipal delegates.
- Articles 96, 125, 153 and 154: a vacant seat may be filled by the municipal assembly, after the
  same nomination.

The regulations of the Assembly of 1996, article 2: deputies are elected by free, direct and secret
vote.

The Ley 127/2019, `goc-2019-735-o60`, from 13 July 2019:

- Articles 5 and 11 c): the right to be elected, and nomination by a municipal assembly.
- Articles 153, 166 a), 180, 183: candidacy commissions of mass organisations prepare the
  proposals. Articles 35 h) and 185: the electoral council checks the requirements. Articles 186,
  191 and 196: the municipal delegates nominate, and may reject.
- Articles 211, 232, 233 and 235: a vacant seat, filled by the delegates after the same nomination
  or by a new election.

## Searches

In Cuba's folder of the mirror at a6b3a6371a1742780aa24cda945015898a2bb490: the words for
candidates and nomination in the Constitution, both electoral laws, the laws on the Assembly and the
President and the regulations of 1996; "partido" in the Constitution and both electoral laws, where
article 5 of the Constitution names the Communist Party as the leading force and no provision read
gives a party the nomination of candidates. No provision read asks a deposit of a candidate.

## Cases

Twenty, written from the text alone before the encoding was read: on four days that the standing
for the Assembly is settled and needs no party, and the same for a vacant seat on two days; no
upper chamber and no vote for the head of state; nothing open on 24 December 2026; and 1 November
1992 outside what the cell covers. The cases do not pin who nominates or checks, which the topic
writes as names the reader cannot guess.

Twenty were written and run; the file now holds the sixteen that hold. Four failed and were
withdrawn, each a fault of the case and not of the cell: two for 2 November 1992, on the head of
state and on the upper chamber, rested on more than the texts of that day say; and two took the
standing for a seat that the delegates fill to be settled, where the cell answers `notApplicable`.
`review.toml` gives each. The two cases that say such a candidate needs no party still hold, and
only because the cell gives no standing there at all.

The default mutation run made eight changes, one at each place that could change, and the cell's and
this review's cases caught all eight.

## Classes

The topic's module names no class.

- Every candidate for the Assembly: stands without a party, nominated by the municipal assembly on
  the proposal of the candidacy commissions.
- A candidate for a vacant seat that the municipal assembly fills: the same, with the election by
  the delegates in the voters' place.

After reading the encoding: the branch `municipal-nomination` answers every candidate, and
`vacant-seat` a seat that the municipal delegates fill, with `notApplicable` for the Assembly. The
reading gave that class the general answer. The difference turns on the topic's module and not on
the law: it says that an office the voters do not elect is `notApplicable`, and the law has the
delegates elect this deputy «en representación de los electores», after the general nomination.
Reading the seat as the office, the class differs, as the cell has it; reading the chamber as the
office, it has the general answer. The reader takes the cell's choice as one the module's words
allow, and its notes say that it is a reading.

Two things the reading adds, which change no answer. Article 234 of the Ley 127 has the vacancy of a
deputy who was also a municipal delegate filled by a delegate; it limits who may stand and asks for
no party. Article 62.2 of the Ley 82 of 1997 and article 33.2 of the Ley 83 of 1997, which the
mirror holds now and the cell's searches did not have, let judges and prosecutors be elected
deputies; they stand as others do.

## Mismatches

Four cases, all withdrawn, as above and in `review.toml`. None is a fault of the cell.

## Citations

Every quote the encoding cites was found in its snapshot at
a6b3a6371a1742780aa24cda945015898a2bb490, with runs of white space read as one: 33 quotes in 32
snapshots. Each supports what rests on it. That no party is needed is read from the rules that say
who may be elected and who nominates, none of which asks for one; that the municipal assembly is the
one that puts the name forward and the national commission a body that vets on its own judgment are
readings that the cell's notes state as such.

## Not checked

The quotes against the Gazette's printed pages. The Constitution of 1976, which the mirror does not
hold, and the law before 2 November 1992. Rules of the electoral commissions and of the candidacy
commissions, of which the mirror holds none. The wordings read are held from the gazette's first
publication, with any correction of errors; the publisher's record lists no later change naming the
provision, which does not show a change by a norm that does not name it.
