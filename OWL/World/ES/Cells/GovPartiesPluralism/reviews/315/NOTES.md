# Spain's party pluralism: review 315

A dual-model reading, assigned by issue #315 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Parties/Pluralism/V1.lean`, and Core's `Narrowed.lean`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names article 6 of the Constitution, articles 1, 2, 3, 4, 9, 10, 12 and 12 bis of the Organic Law 6/2002 and article 515 of the Penal Code of 1995. `Local.lean` holds no fact. So the reader knew those articles before the search.
- Zedland's cases on the same topic, for the shape of a case. Its law is invented.
- The text mirror at the pinned commit `73bd99dad123`.

The reader was not wholly blind. While reading `docs/cells.md` for an earlier review, the reader saw an excerpt of this cell: a gap that names the Law 54/1978, the Law 21/1976, the Law 45/1959 on public order until 6 June 1981 and the Penal Code of 1973 until 24 May 1996. The cases for the years before 2002 were written from the Law 54/1978, which the mirror holds at the pin, and not from that excerpt.

That the cell has an earlier review, 143, was seen from its folder's name, and it was not opened. `main`'s log was not listed for this cell.

The searches of the mirror, in `ES` at `73bd99dad123`:

1. Every norm: `partido` or `partidos` near `polític`.
2. Every norm: `asociaciones` and `derecho de asociaci`, for the kinds of association that are banned.
3. Every norm: `asociación ilícita` and `asociaciones ilícitas`.
4. Every norm: `ideolog`, `frente`, `Movimiento Nacional` and `partido único`, for a required ideology, a leading party or a front. No hit names any for a party in force under the Constitution.
5. The Penal Code, the electoral law, the Judiciary Act and the Organic Law 6/2002: `disolu`.
6. The Organic Law 4/1981, every article: `partido`, `asocia`.

## Provisions found

- The Constitution, article 6, from 29 December 1978: parties express political pluralism; their creation and activity are free within respect for the Constitution and the law; their structure and working must be democratic. Article 22: associations with criminal ends or means are illegal, only a reasoned court decision dissolves or suspends one, and secret and paramilitary ones are banned. Article 55.1: the rights that a state of exception or siege may suspend, without article 22. Article 127: judges and prosecutors in post may not belong to a party.
- The Law 54/1978 on political parties, in force from 9 December 1978 to 28 June 2002. Article 1: Spaniards may create parties freely. Article 2: a notarial act with the statutes is deposited in the register, and the party has legal personality on the twenty-first day. Article 3: signs of criminal unlawfulness go to the prosecutor and a court. Article 4: democratic principles. Article 5: only a court suspends or dissolves a party, for unlawful association under the Penal Code or for an organization or activity against democratic principles.
- The Organic Law 6/2002, from 29 June 2002. Article 1: free creation, by Spaniards, and from 1 April 2015 by citizens of the European Union. Article 2: who may promote a party. Articles 3 to 5: the founding act, the statutes, the name and the register. Articles 6 to 8: democratic structure and working. Article 9: respect for constitutional values, and the conduct for which a party is declared illegal. Articles 10 and 11: a court dissolves a party in three cases. Article 12.1 b): a party that carries on a dissolved one is not to be created. Article 12 bis, from 1 April 2015: a court declares a party extinct where it does not adapt its statutes, renew its organs or present its accounts. The single repealing provision repeals the Law 54/1978.
- The Penal Code of 1995, article 515, from 24 May 1996, in six wordings: which associations are unlawful. Article 520: the courts dissolve them. Article 129: the dissolution and the suspension of an association.
- The Organic Law 4/1981, article 22, from 6 June 1981: in a state of exception the parties' own meetings are not banned, dissolved or put under authorization.
- The electoral law, article 44: which parties present candidates, and from 29 June 2002 the bar on lists that carry on a dissolved party.

## Classes found in the text

The topic has no standard facts, and asks what a party may be. The text gives no class of party for which the answer would be other than several. What it treats apart is accounted for by a kind of the checklist:

- A party that is an unlawful association, a secret one or a paramilitary one, and from 29 June 2002 one that carries on a dissolved party: banned kinds.
- A party that a citizen of another state of the Union founds, from 1 April 2015: free as any other. Before, the two laws give the freedom to «los españoles», and say nothing of a foreigner's party.
- A party registered before the Law 54/1978 or before the Organic Law 6/2002: it keeps its personality, by the transitional provision of each.

## Points the text leaves open

- Whether the duty to respect the Constitution, its values and democratic principles (article 6 of the Constitution, article 4 of the Law 54/1978, articles 6 and 9.1 of the Organic Law 6/2002) is «an ideology or loyalty every party must follow». No case pins it.
- Whether emergency law could suspend a party between 29 December 1978 and 5 June 1981. The earlier law on public order is not in the mirror. The cases on emergency law start on 6 June 1981.
- What else the Penal Code of 1973 and the articles of the Law 21/1976 that stayed in force said before 2002. The mirror holds neither. The cases pin that several parties are allowed all the same, since article 6 of the Constitution and article 1 of the Law 54/1978 say so of every party.

## Cases

Twenty-four cases were written from the text alone, before the encoding was read: the day before the cell; the headline, the effective answer and the kinds of the checklist on the first day, on the last day of the law of 1978, on the first day of the law of 2002, on the first day of its reform of 2015 and in 2026; and emergency law from 1981.

Before the commit that holds them, the cases were type-checked against an empty stand-in cell, with the cell's `Local` module built and nothing else of the cell.

## After the encoding was read

The cell was first read as it stood at `adfee02f`. Of the twenty-four blind cases, seventeen held on it and seven did not. All seven are on days before 29 June 2002. On the cell as pull request 336 amended it, all but the five withdrawn cases hold. The next section says what the amendment changed.

The cell left the whole answer a gap until 28 June 2002. The gap named the Law 54/1978, the articles left of the Law 21/1976, until 6 June 1981 the Law 45/1959 on public order, and until 24 May 1996 the Penal Code of 1973, and said that the mirror held none of them. The cell's notes give the commit of the search: the mirror at `b09dbad` had no such law. At the pinned commit it holds the Law 54/1978.

Where the reader had left a point open, the cell answers so:

- A required ideology is searched, not found. The notes say why the duty to respect constitutional values is not one. The reader finds that supported.
- Emergency law before 6 June 1981: the gap names the Law 45/1959.

The earlier review, 143, was read after the cases. It read the mirror at a commit that did not hold the Law 54/1978.

## The amendment

Pull request 336 amended the cell. The review now reads the cell on `main` after it. The pin of the mirror moved in the same days, from `73bd99dad123` to `3b2bfb20d517`, and changed no provision of this cell.

The field `commit` of `review.toml` still names the commit the cell was first read at, before the amendment. The review check compares the cell there with the cell on `main`, and refuses a mismatch that ended fixed where the two are the same.

The reader read the amendment against the text:

- Until 5 June 1981 the whole answer stays a gap, which now names the Law 45/1959 alone. The repealing provision of the Organic Law 4/1981 names the articles it repeals from the next day.
- From 6 June 1981 the headline rests on article 6 of the Constitution, and the effective answer also on articles 1, 2, 3 and 5 of the Law 54/1978 and article 22 of the Constitution. The text supports each.
- Three kinds are found. Registration rests on articles 2.1 and 3.1, and dissolution on articles 5.1 and 5.2. The banned kinds rest on article 22.2 and 22.5 of the Constitution, which article 1 of the law brings in, and on article 5.2 a). The text supports each.
- From 24 May 1996 the banned kinds rest also on article 515 of the Penal Code of 1995. The wording of 1 February 2000 adds a sixth kind of unlawful association. The cell cites the wording of 1996 to 28 June 2002, and its notes say that the words it quotes stay. The answer is the same.
- Four kinds are searched. The reader's own searches found no provision for any of them either.

The reader found no fault in it.

## Mismatches

The maintainer settled them.

- `r315_several_parties_on_28_june_2002` and `r315_dissolution_has_grounds_on_28_june_2002`: fixed by pull request 336, which answers from the Law 54/1978 from 6 June 1981. The cases stand as they were written, and hold.
- `r315_several_parties_from_the_first_day`, `r315_the_law_of_1978_leaves_several_parties`, `r315_dissolution_has_grounds_from_the_first_day`, `r315_some_kinds_are_banned_from_the_first_day` and `r315_a_party_is_registered_from_the_first_day`: withdrawn. Until 5 June 1981 the Law 45/1959 on public order, which the mirror does not hold, was partly in force, and the checklist has no way to say that a law in force was not read.

## Cases written after the encoding was read

Seven cases stand under a heading of their own at the end of `Cases.lean`. They were written after the encoding and the amendment had been read, so they are not blind. They ask about the gap and the headline on 5 and 6 June 1981, the kinds found from 6 June 1981, the Penal Code of 1995 on 23 and 24 May 1996, and the kinds found and the law on registration on 28 and 29 June 2002. All seven hold.

## Provisions that only one side found

None of the author's: every snapshot the cell cites is in the reader's list. Thirty-four of the reader's, five of them of the Law 54/1978. The amended cell cites six that it did not cite before. `review.toml` says of each what it changes or why it changes nothing.

## Citations

Each of the cell's thirty-two quotes was searched for in its snapshot at the pinned commit, with runs of white space taken as one space. Each is there, and no snapshot is a marker. Each quote supports what rests on it. The search was made on the amended cell.

## Classes

The text gives no class of party whose answer differs, before or after 29 June 2002. The kinds of party it bans are accounted for on the checklist. The amended cell's notes have a "Classes" section that says the same. The amendment added no class: it added two versions, from 6 June 1981 and from 24 May 1996, and the later cases stand on both sides of each day.

## Points for a maintainer to judge

- Two laws that the mirror does not hold are treated in two ways. Until 5 June 1981 the Law 45/1959 leaves the whole answer a gap, by the maintainer's decision. From 6 June 1981 the articles left of the Law 21/1976 do not stop the answer, by a reading that the cell gives under "Choices" and lists under "Left to a person": a rule that named a leading party, a front or an ideology would oppose article 1 and article 5.2 of the Law 54/1978 and article 6 of the Constitution. The text the reader has supports that reading, and the reader has not seen the articles.

## The mutation check

`owl review --mutants`, the default run, on the amended cell found five places to change and made five changes: the first day of each version, one day later. All five were caught. The first run left one standing, the first day of 29 June 2002, and the last of the later cases was written to catch it.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The Law 21/1976, the Law 45/1959 and the Penal Code of 1973, which the mirror does not hold.
- Rules made under the first final provision of the Organic Law 6/2002, which the mirror does not hold.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Opus 5.6: two models of one family, and where they agree, the agreement of two models of one family is weaker evidence than that of two families.
