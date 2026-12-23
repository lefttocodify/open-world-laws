# Spain's constitutional amendment: review 309

A dual-model reading, assigned by issue #309 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. This file was written in two steps: the sections down to "Cases" with the provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean`, `NOTES.md` and its earlier review were opened, and the sections after it once the cases had been run.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Constitution/Amendment/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The first names articles 167 and 168 of the Constitution and the Standing Orders of the Congress of 1982 and of the Senate of 1994. The second has three fields: `part`, what the amendment touches; `passage`, which way the chambers went under article 167; and `referendum`, whether one was asked for. So the reader knew the cell's classes before the search.
- `docs/cells.md` says of this cell that the ratification by the new Senate rests on article 159 of the Senate's Standing Orders beside article 79.2 of the Constitution, that a majority given as a fraction is read as a share of all the members, and that what an actor is obliged to do is not a step. The reader has not pinned the first or the last.
- The reader had read the cell `ES:civic.direct-democracy` for review 308, which cites articles 79, 166 and 168 and leaves the referendum of article 167.3 out.
- The folder `reviews/` holds an earlier review, 111. Its name was seen, and nothing in it was opened.
- The text mirror at the pinned commit `73bd99dad123`, whose folder `ES` holds 51 norms.

Nothing else of the cell was seen, and `main`'s log was not listed.

The searches of the mirror, in `ES` at `73bd99dad123`, every norm:

1. `reforma constitucional`, `reforma de la Constitución`, `revisión de la Constitución`, `revisión total`, and the articles 166 to 169 by number. The hits on the amendment are articles 75 and 166 to 169 of the Constitution, articles 146 and 147 of the Congress's Standing Orders, articles 152 to 159 of the Senate's, and article 7 of the Organic Law 2/1980. The rest are articles of the same numbers in other laws.
2. `Consejo de Estado`, for a duty to consult it. No hit speaks of amending the Constitution. The manifest records the Organic Law 3/1980 on that council and a change to it from 30 December 2004, and the mirror holds no snapshot of either.
3. The titles in the manifest's norm records with the standing orders of either chamber: those of 1982 and 1994, which the mirror holds.

## Provisions found

- The Constitution, article 167. Paragraph 1: three fifths of each chamber; without agreement between them, a joint committee gives a text that both vote on. Paragraph 2: failing that, if the text had an absolute majority in the Senate, the Congress may pass the amendment by two thirds. Paragraph 3: a referendum if a tenth of the members of either chamber ask for it within fifteen days of the approval.
- The Constitution, article 168: for a total revision, or a partial one that touches the preliminary title, the first section of the second chapter of Title I, or Title II: the principle passed by two thirds of each chamber and the Cortes dissolved at once; the new chambers ratify the decision and pass the new text by two thirds of both; and a referendum in every case.
- The Constitution, article 169: no amendment may be started in time of war or while one of the states of article 116 is in force. Article 116.5: the Congress may not be dissolved while one of them is declared.
- The Constitution, article 166: who may propose an amendment, which the topic leaves out. Article 79: a quorum of a majority of the members, and a majority of those present unless a special one is set.
- The Congress's Standing Orders, article 146, from 24 February 1982: a final vote of three fifths of the members of the Congress; the joint committee's text needs the same; then the way of article 167.2. Article 147: two thirds of its members for the principle; the new Congress ratifies; two thirds of its members for the new text.
- The Senate's Standing Orders, from 10 May 1994. Article 156: three fifths of the Senators in a final vote on the whole, and for the joint committee's text. Article 157: a tenth of the Senators may ask for a referendum. Article 158: two thirds of the number of Senators for the principle. Article 159: the new Senate ratifies by an absolute majority of its members, and passes the text by two thirds. The final provision repeals the Standing Orders of 26 May 1982, which the mirror does not hold.
- A proposal of amendment, as against a bill of the Government, is first put to a vote on taking it into consideration: articles 126.5 and 146.1 of the Congress's Standing Orders and articles 108 and 153 of the Senate's.
- The Organic Law 2/1980, article 7: the referendum is called within thirty days of the notice from the Cortes and held within the next sixty. Article 5.1 and article 16.4: how it is decided and counted. No provision says what majority ratifies.

## Classes found in the text

- By what the amendment touches: the four matters of article 168.1, whose procedure is another one.
- By the way of the chambers under article 167: agreement at once, a joint committee, or article 167.2.
- By whether a tenth of the members of a chamber ask for a referendum under article 167.3.
- By the time at which the amendment is proposed: in time of war, or while a state of alarm, exception or siege is in force, article 169 lets none begin. The answer differs: no step can start it.
- By the form of the text: a proposal is taken into consideration by a vote before it goes on, and a Government's bill is not.

## Points the text leaves open

- What majority of the voters ratifies the amendment, and of what: no text in the mirror says so.
- Of what the two thirds of article 167.2 are a share. Article 168's are put beyond doubt by the Standing Orders, and article 167.2's words are repeated there without a base.
- How the way through a joint committee is written as steps, since both chambers have voted once before it.
- Whether the dissolution and the elections, the royal decree that calls the referendum, and the King's assent are steps.
- What the new Senate needed to ratify before 10 May 1994: the earlier Standing Orders are not in the mirror.

The reader pins none of these. The cases on article 168, on article 167.2 and on the referendum say only which answers are the same and which are not.

## Cases

Fifteen cases were written from the text alone, before the encoding was read: the day before the first day; three fifths of the Congress and three fifths of the Senate on 29 December 1978, 24 February 1982, 10 May 1994 and in 2026; that the way of article 167.2 and a referendum asked for each change the answer, in 1978 and in 2026; that article 168 gives another answer, in 1978 and in 2026; that its four matters have one procedure; and that this procedure does not turn on the way of the chambers or on a request.

## After reading the encoding

This section tells of the cell as first merged, before its three amendments.

Of the fifteen cases, eleven hold as they were written and four were withdrawn, under "Mismatches". Since a commit whose cases fail does not build, the reading is one commit: the sections above and the cases were written before the encoding was read, and are unchanged but for the four cases taken out, with the definitions only they used, and some lines wrapped.

On the points the reader left open:

- The majority of the referendum is a `human` blocker in every answer with a referendum, on article 167.3 or 168.3. The reader finds the blocker right: no provision found sets that majority.
- The cell reads the two thirds and the absolute majority of article 167.2 as shares of all the members, by a rule its notes state, and says that no text gives the base.
- The way through a joint committee is the committee's text, as an `initiative`, then three fifths of each chamber. The notes say why the first votes are not listed.
- The dissolution, the royal decrees and the notices between the presidents are obliged acts, and not steps.
- The notes say that the Senate's earlier Standing Orders are not in the mirror, and give article 79 for the ratification by the new Senate before 10 May 1994. The branch is undetermined in every version, so no answer turns on it.

The reader found two classes with no branch, and sent them to the maintainer as findings:

- An amendment to be started in time of war, or while a state of alarm, exception or siege is in force. Article 169 lets none begin, so the votes of the general branch do not lead to one. The cell's notes said that article 169 is not a step, and `Local` had no field for it.
- An amendment brought as a proposal and not as a bill of the Government. From 24 February 1982 a proposal in the Congress first needs that chamber's vote to take it into consideration, articles 126.5 and 146.1 of its Standing Orders, and from 10 May 1994 one in the Senate that chamber's, articles 108 and 153.

## The amendments

The review reads the cell on `main` at `1be905c2`, after three amendments:

- Pull request 330 gave both classes their branches: `war-or-emergency`, `congress-proposal` and `senate-proposal`.
- Pull request 355 made a proposal before 24 February 1982 a gap. The reader had missed article 89 of the Constitution, which leaves how a proposal goes to the chambers' Standing Orders, and found it when reading the first amendment.
- Pull request 356 put the Government's view first in `congress-proposal`, which the reader found missing when reading the second amendment, and added `government-consent`. The reader had read the words of article 126.2 on the consent and had not taken them for a class. The maintainer asked whether they are one, and the text says they are.

The eleven blind cases that held still hold. The amendments added three fields to `Local`, `brought`, `emergency` and `budgetary`, and none has a default, so each literal of the blind cases gained `brought := .bill`, `emergency := false` and `budgetary := false`: the values of the standard amendment, which the cases were about. The facts of the four withdrawn cases in `review.toml` gained the same. Nothing else in the blind cases changed.

`main` has since moved its pin to the mirror's commit `98a5baeb3953`. The folder `ES` is the same there, by its tree's hash, as at `3b2bfb20d517`, where the reader read the texts below.

Each new branch was read against the text:

- `war-or-emergency`, in each version. Article 169 bars the start of any amendment, whatever it touches and whoever brings it, so its precedence over every other branch is right. The topic's answer is a list of steps and cannot say that there is none, and the blocker says so.
- `congress-proposal` and `senate-proposal`, from 29 December 1978 to 23 February 1982. Article 166 brings an amendment under paragraphs 1 and 2 of article 87, and article 89 leaves the way of a proposal to the Standing Orders. Those of that time are not in the mirror, so the gaps are right. A bill of the Government does not wait for them: article 167 gives its votes.
- `congress-proposal`, from 24 February 1982. Article 146.1 sends a proposal of amendment the way of a proposal of law. Article 126.2 has the Government asked for its view, which article 126.4 has read before the debate, "si lo hubiere", and article 126.5 has the Congress vote on taking it into consideration. The Government does not decide there and its view does not bind, so it is a consultation. The wording of 31 July 2025 keeps this.
- `senate-proposal`, from 24 February 1982 to 9 May 1994, a gap: the Senate's Standing Orders of that time are not in the mirror. From 10 May 1994, articles 108 and 153 have the Senate vote on taking it into consideration, and article 125 of the Congress's Standing Orders spares it a second such vote. Article 151.1 asks the Government for its consent only, so no consultation is right.
- `government-consent`. Article 134.6 of the Constitution asks for the consent for "Toda proposición o enmienda", with no exception for an amendment of the Constitution, and the Standing Orders send a proposal of amendment the way on which that consent is asked for: articles 126.2 and 146.1 of the Congress's, and article 151.1 of the Senate's, on "Toda proposición de ley presentada en el Senado", with article 153, which calls the proposal a "proposición de ley de reforma constitucional". So the consent reaches it. Without it the proposal does not go on, so it is a decision and not a consultation. In the Congress the view and the consent are asked for in one act, and the text sets no order between them; the cell lists them as the sentence does.
- From 15 November 2025 articles 108.3 and 151.3 of the Senate's Standing Orders let its Bureau reject a refusal that is not well founded. The reader agrees that this adds no version. Article 134.6 still asks for the consent, and Standing Orders cannot take it away. The cell's notes give the other reading, under which a refusal rejected is a second way on.

One point for the cell's notes, on which no answer turns: they say that among the steps of a proposal with a referendum asked for, or on a part article 168 names, the vote to take it into consideration comes first. In the Congress from 24 February 1982 the Government's view now comes before it, and its consent where the budget is touched. Those branches are undetermined and list no steps.

## Cases written after the encoding was read

The eighteen cases under "After the amendments" in `Cases.lean` were written after the encoding had been read, so they are not blind. They pin the gaps of a proposal before 24 February 1982, and of one of Senators until 9 May 1994; the steps of each of the three ways from those days on, with the Government's view in the Congress and none in the Senate; the consent on both sides of 24 February 1982 and of 10 May 1994; that nothing changes on 15 November 2025; that a bill needs no consent; and that article 169, article 168 and a referendum asked for come before the consent. All eighteen hold.

## Mismatches

The four cases on the standard amendment, on 29 December 1978, 24 February 1982, 10 May 1994 and in 2026: withdrawn. Each listed three fifths of the Congress and three fifths of the Senate and nothing more. The cell adds a wait of fifteen days. The reader read article 167.3 again: a tenth of the members of either chamber may ask for a referendum «dentro de los quince días siguientes a su aprobación», so an amendment that draws no request waits until they have passed. The reader had found the period and left it out of the cases. The two votes are as the cases had them.

No mismatch was settled by an amendment: the classes the amendments added were findings, on which no blind case had been written.

## Citations

Each of the cell's 32 quotes was searched for in its snapshot at `3b2bfb20d517`, runs of white space taken as one space. Each is there once.

- Article 167.1 of the Constitution, with article 146.2 of the Congress's Standing Orders from 1982 and article 156.1 of the Senate's from 1994, supports the three fifths of all the members. Article 167.3 supports the fifteen days.
- The second sentence of article 167.1, article 146.3 and the first sentence of article 156.4 support the way through the committee. Article 167.2 and article 156.4 support the third way.
- The three paragraphs of article 168 support that the protected parts have a procedure of their own, with a referendum whose majority no text gives.
- Article 169 supports the bar. Articles 87, 89 and 166 support that a proposal goes by the Standing Orders.
- Articles 126, 127 and 146.1 of the Congress's Standing Orders, and articles 93 and 153 of the Senate's with article 125 of the Congress's, support the vote on taking a proposal into consideration, and article 79 of the Constitution its majority and quorum.
- Article 134.6 of the Constitution, with articles 126.2 and 126.3 of the Congress's Standing Orders and 151.1 and 151.3 of the Senate's, supports the consent, which silence gives.

## Classes

- In each version, a total revision and an amendment that touches the preliminary title, the first section of the second chapter of Title I, or Title II, article 168: `protected-part`.
- In each version, a bill passed on a joint committee's text, article 167.1: `committee`, and any amendment so passed with a referendum asked for `committee-referendum`.
- In each version, a bill passed as article 167.2 says: `override`, and any amendment so passed with a referendum asked for `override-referendum`.
- In each version, one on which a referendum was asked for, article 167.3: `referendum`.
- In each version, an amendment to be started in time of war, or while a state of alarm, exception or siege is in force, article 169: `war-or-emergency`.
- In each version, a proposal put to the Congress, of Deputies or of the assembly of an Autonomous Community: `congress-proposal`.
- In each version, a proposal of Senators: `senate-proposal`.
- A proposal that would raise the budget's credits or lower its revenue, put to the Congress from 24 February 1982 or of Senators from 10 May 1994: `government-consent`. Before those days it takes the gap of its chamber's proposals.
- A bill of the Government that would do so: article 134.6 does not name it, so it has no different answer.

## The mutation check

`owl review --mutants`, the default run, on the amended cell found 27 places and made eight changes: the four shares, the fifteen days, and the conditions of `war-or-emergency`, `referendum` and `committee`. All eight were caught. The other places, among them the condition of `government-consent`, were not tried; the later cases pin that branch on each side of its first days.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado: the mirror's snapshots are cut from the consolidated text.
- The Congress's Standing Orders before 24 February 1982 and the Senate's before 10 May 1994, which the mirror does not hold.
- The Organic Law 3/1980 on the Council of State, which the manifest records and the mirror does not hold, for any duty to consult it on a bill to amend the Constitution.
- Whether the Senate's Standing Orders and those of the Congress before the days above asked for the Government's view or consent: they are not in the mirror.
- Independence beyond what this file says: the cell and this reading may be the work of models of one family, whose agreement is weaker evidence than that of two families.
