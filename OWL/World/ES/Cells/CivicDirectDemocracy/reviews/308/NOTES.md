# Spain's direct democracy: review 308

A dual-model reading, assigned by issue #308 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. This file was written in two steps: the sections down to "Cases" with the provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean`, `NOTES.md` and its earlier review were opened, and the sections after it once the cases had been run. The sections after "Cases" were brought in step with the cell on 23 December 2026, once pull request 331 had amended it. `Local` then had a new field, so the literal of the two blind cases on the budget gained `extended := false`, and the blind cases and the record are one commit, since the first alone would not build.

## Read before the cases

- The topic's module, `OWL/Topics/Civic/DirectDemocracy/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The first lists articles 79, 87, 92, 134, 166 and 168 of the Constitution, articles 2, 3, 7 and 13 of the Organic Law 3/1984 and articles 126 and 127 of the Congress's Standing Orders. The second has one field, `budgetary`, on article 134.6 of the Constitution. So the reader knew both before the search.
- `docs/cells.md` says of this cell that its device is delegated until its organic law's first day, and that a proposal that touches the budget has an exception for the Government's consent.
- The folder `reviews/` holds an earlier review, 155. Its name was seen, and nothing in it was opened.
- The text mirror at the pinned commit `73bd99dad123`, whose folder `ES` holds 51 norms.

Nothing else of the cell was seen, and `main`'s log was not listed.

The searches of the mirror, in `ES` at `73bd99dad123`, every norm:

1. `referéndum`, `iniciativa popular`, `iniciativa legislativa popular`, `proposición de ley de iniciativa`. The hits are in the Constitution, the Organic Law 2/1980 on referendums, the Organic Law 3/1984 on the popular initiative, the Standing Orders of the Congress and of the Senate, the law on the Constitutional Court, the electoral law, the Criminal Code and the law on the Government.
2. `derecho de petición`, `firmas`: besides those, article 29 of the Constitution, and passages on candidates, local government, wills and workers' representatives.
3. In the Constitution, `ley orgánica` and its plural, for the matters article 87.3 keeps from the voters.
4. The titles in the manifest's norm records with `iniciativa legislativa popular`, `referéndum`, `derecho de petición`. The records name the laws of the Autonomous Communities on their own initiatives, which the topic leaves to their cells.

## Provisions found

- The Constitution, article 87.3: an organic law sets the forms and requirements of the popular initiative for proposals of law; «En todo caso se exigirán no menos de 500.000 firmas acreditadas»; it may not be used on matters of organic laws, on taxes, on international matters or on the prerogative of mercy. Article 166 gives the initiative for amending the Constitution to those of article 87.1 and 87.2, who are not the voters.
- The Constitution, article 92: a consultative referendum, which the King calls on the proposal of the head of the Government with the leave of the Congress. Articles 29 and 77: petitions, which force no vote.
- The Constitution, article 167.3: an amendment goes to a referendum if a tenth of the members of either chamber ask for it. Article 168: a total revision, or a partial one that touches the preliminary title, the first section of the second chapter of Title I, or Title II, is always put to a referendum.
- The Constitution, article 79: the chambers need the presence of a majority of their members, and decide by a majority of those present. Article 134.6: a proposal that raises credits or lowers revenue needs the Government's consent to go on. Article 81.1 and the articles that call for an organic law: the matters of those laws.
- The Organic Law 3/1984, from 16 April 1984. Article 2: the matters left out, those of organic laws, taxes, international matters, mercy, and those of articles 131 and 134.1 of the Constitution. Article 3.1: at least 500,000 voters. Article 7.3: six months from the notice of admission, and from 28 May 2006 nine; in both wordings three months more for a serious cause that the Bureau of the Congress finds. Article 13.1: the proposal may be put on the agenda for the vote on taking it into consideration, and from 28 May 2006 must be within six months. Article 13.2, from 1 April 2015: a person the promoters name is heard in committee before that debate.
- The Congress's Standing Orders, article 127: popular proposals follow article 126. Article 126: they are sent to the Government for its view, and for its consent if they would raise credits or lower revenue; after thirty days without an express refusal the proposal may go on the agenda; the House then votes whether to take it into consideration. Articles 78 and 79: the presence of a majority of the members, and a simple majority of those present.
- The Organic Law 2/1980, articles 2, 6 and 7: the state alone authorises a referendum, and voters are not given a way to ask for one.
- Articles 151 and 152.2 of the Constitution, and the fourth transitional provision: votes on the Statutes of Autonomy, in the provinces concerned.

## Classes found in the text

- Proposals that would raise the budget's credits or lower its revenue, article 134.6 of the Constitution and article 126.2 of the Standing Orders, from the first day of the Organic Law: they need the Government's consent. The answer differs in the steps.
- Proposals for which the Bureau of the Congress finds a serious cause, article 7.3 of the Organic Law, from 16 April 1984: the time to gather signatures is three months longer. The answer differs in the time.
- Proposals on the matters left out, which are the field `excluded` and not a class.
- Proposals of the Assemblies of the Autonomous Communities: not made by voters, so not in the question.

## Points the text leaves open

- How far the steps go into detail: the notice to the Government, its thirty days, the hearing in committee from 2015, and the vote itself. The reader pins only what differs between two answers.
- How the matters of organic laws are named one by one, and whether the amendment of the Constitution, which article 166 keeps from the voters, belongs in the list of matters. The reader pins only that the reform of 2006 changed nothing in it.
- Whether the referendums on Statutes of Autonomy belong in `mandatory`: they are votes of the provinces concerned, and the topic leaves regional votes out. The reader pins only that the list is not empty and does not change.
- Whether, before 16 April 1984, the 500,000 of article 87.3 is an answer on the signatures by itself. The reader pins only that no time to gather them is given.

## Cases

Eighteen cases were written from the text alone, before the encoding was read: the day before the first day; no vote of the voters on their own proposals or on a law passed, in 1978 and in 2026; the signatures from 16 April 1984 and in 2026; the time to gather them before 16 April 1984, on that day, on each side of 28 May 2006 and in 2026; that the reform of 2006 changes the steps and not the matters; that a proposal which touches the budget has other steps, in 1984 and in 2026; and that some amendments go to the voters, the same ones in 1978 and in 2026.

## After reading the encoding

All eighteen cases hold, as they were written. The cell has three versions, from 29 December 1978, 16 April 1984 and 28 May 2006, the boundaries the reader had found, and had one exception, `government-consent`, in the second and the third, when it was first read.

On the points the reader left open, the cell decides as follows, and its notes give the reason for each:

- The steps are the Government's view as a consultation, from 28 May 2006 the six months, and the plenary's vote. For a proposal that touches the budget, the Government's decision comes after the consultation. The thirty days and the hearing of 2015 are in the notes. The reader finds each step in the words the cell cites.
- The matters of organic laws are read one by one from the articles that call for one, and `.constitution .anyPart` rests on article 166. The reader's own list of those articles holds the same ones. Article 135, from 27 September 2011, calls for one too, on a matter the list already has, `.budget`.
- `mandatory` is the four matters of article 168.1, without the Statutes of Autonomy.
- Until 15 April 1984 the whole device is `delegated` to the legislature, so the 500,000 of article 87.3 is in the notes and not in the answer.

The reader found one class with no branch, which the next section takes up.

## The amendment

The cell was first read as merged at `7a49acc4`. It then had no branch for a proposal whose time to gather signatures the Bureau of the Congress has extended, and the reader sent that to the coordinator as a finding. Pull request 331 gave it the branch `extended-period`, on the fact `extended`, in the second and the third version. The review now reads the cell on `main` at `e9463fc6`. The eighteen blind cases hold on the amended cell, with no change but the new field.

The branch was read against the text:

- The words are the second sentence of article 7.3 of the Organic Law 3/1984, in each of its two wordings, and the cell quotes each in its version. Three months on six are nine, from 16 April 1984 to 27 May 2006; three on nine are twelve, from 28 May 2006. The sums are in the cell's notes.
- The fact is that the Bureau has extended the period, and not that a «causa mayor» exists. The text leaves the finding to the Bureau, so this asks no one to judge it.
- `extended-period` applies where the budget is not touched, and `government-consent` where it is, so the two never meet. Article 7.3 draws no line by cost, and `government-consent` gives the extended time too where both facts hold. The steps, the signatures and the matters are those of the branch without the extension.
- Before 16 April 1984 the whole device is delegated, and neither fact changes the answer.

## Cases written after the encoding was read

The eight cases under "After the amendment" in `Cases.lean` were written after the encoding had been read, so they are not blind. They pin the extended time before 16 April 1984, on that day, on each side of 28 May 2006 and in 2026, for a proposal that touches the budget and for one that does not, and that the steps and the signatures stay as they are. All eight hold.

## Mismatches

None. No blind case failed: the finding was of a class that no case could state while `Local` had no fact.

## Citations

Each of the cell's 53 quotes was searched for in its snapshot at `73bd99dad123`, runs of white space taken as one space. Each is there once.

- Articles 87.3 of the Constitution and 3.1, 7.3 and 13.1 of the Organic Law 3/1984 support the signatures, the time and the six months, each in the wording in force on its version's first day. The amendment's two quotes, of the extension in article 7.3, support the extended time.
- Articles 126 and 127 of the Standing Orders, with articles 79 and 134.6 of the Constitution, support the steps.
- The articles of the Constitution that call for an organic law, with articles 87.3 and 166 and article 2 of the Organic Law, support the matters.
- Articles 92 and 166 support that no text gives voters a vote of their own, with the searches. Article 168 supports the amendments that go to the voters.

The cell's searches name the mirror at `b09dbad`, with 29 norms, and the amendment's names the pin. The reader's search 1, over the 51 norms at the pin, found no other way for voters to force a vote.

## Classes

- From 16 April 1984, a proposal that would raise the budget's credits or lower its revenue, article 134.6 of the Constitution and article 126.2 of the Standing Orders: the Government's consent is a further step. Branch `government-consent`.
- From 16 April 1984, a proposal for which the Bureau of the Congress finds a serious cause, article 7.3 of the Organic Law 3/1984, «Este plazo podrá ser prorrogado por tres meses»: up to nine months to gather the signatures, and from 28 May 2006 up to twelve. Branch `extended-period`, and `government-consent` where the proposal touches the budget too.
- Proposals lodged outside the sessions, article 4 of the Organic Law: the periods start later and are as long. The text gives this class no different answer.
- Proposals before a chamber when it is dissolved, article 14 of the Organic Law: no new signatures are needed. The text gives this class no different answer.

## The mutation check

`owl review --mutants`, the default run, on the amended cell found 26 places and made eight changes: the two thresholds, the cell's first day, the condition of `government-consent` in both versions, the number of signatures, and the extended and the base time under the wording of 1984. All eight were caught. The run did not reach the condition of `extended-period`, which the cases on the extended time pin.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado: the mirror's snapshots are cut from the consolidated text.
- The law that reworded the Organic Law 3/1984 from 28 May 2006, published as `BOE-A-2006-9290`: the mirror does not hold it, so its transitional provisions, on proposals already begun, were not read.
- Independence beyond what this file says: the reader and the writer of the cell may be models of one family, whose agreement is weaker evidence than that of two families.
