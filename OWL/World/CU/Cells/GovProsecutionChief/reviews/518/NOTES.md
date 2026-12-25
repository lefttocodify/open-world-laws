# Cuba's chief prosecutor: review 518

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md` and the
texts at the pin `1ce210c26b54`. The comment of `Local.lean` gives 13 July 1992 as the first day
on which the mirror holds the Constitution of 1976.

The reader had read earlier revisions of this cell, its encoding, cases and notes, in earlier
readings, and had a ruling of the coordinator on one of them: article 227 c) of Ley No. 131 keeps
who gives general instructions open wherever an indication counts as an instruction. The cases
rest on that ruling where they ask about general instructions from 2020. No earlier review folder
was opened while they were written. The git status that the session showed listed the titles of
five commits on `main`, none of which names this cell. The log of `main` was not printed, and no
issue or pull request of the cell was read.

## Provisions found

The ids of the Constitution of 1976 follow its numbers of 1976; the number printed since 1992 is
given after each.

- Constitution of 1976: article 66 (68), the rules of the State's organs; 72 (74), the President
  of the Council of State is head of state and of government; 73 (75), the Assembly elects the
  Fiscal General and revokes those it elects; 88 (90 i), the Council of State instructs the
  Fiscalía; 101-de-1992, the National Defence Council; 130 to 133 (127 to 130), the Fiscalía is
  subordinated to the Assembly and the Council of State, the Fiscal General receives direct
  instructions of the Council, the Assembly elects and revokes, and he accounts to it.
- Ley No. 83/1997: articles 2, 3, 9.5, 29, 34, 35 and the first special provision.
- Reglamento of the Assembly of 1996, article 100: the «acuerdos o instrucciones» that the
  Assembly or the Council of State gave the Fiscalía.
- Ley No. 75/1994, articles 10, 13 and 25: in an exceptional situation the National Defence
  Council is the highest organ of power and adopts the dispositions under which the Fiscalía
  works.
- Constitution of 2019: articles 109 f), 122 k), 128 f), 157, 158, 218 and the second
  transitional provision.
- Ley No. 131/2019: articles 226, 227 c), 236, 308 and 312.
- Ley No. 136/2020: articles 23 f), 105 and 106.
- Ley No. 160/2022: articles 2, 22, 72 and 115.
- Decreto Presidencial 679/2023: articles 3.1 and 96.

## Points the text leaves open, as read before the cases

- General instructions, 1998 to April 2019: the Council of State gives them. Article 100 of the
  Reglamento of 1996 names instructions of the Assembly too, so who else may give them is open.
- A case, 1998 to April 2019: «instrucciones directas» is not limited to general ones.
- From 10 April 2019: the Fiscalía is subordinated to the President, while article 2.2 of Ley
  No. 83 still names the Council of State until 10 May 2023 and article 100 of the Reglamento
  stands until 16 January 2020.
- From 16 January 2020: articles 227 c) and 312 of Ley No. 131 let the Assembly and the Council
  of State give «indicaciones» to state institutions.
- From 19 October 2023: article 3.1 of Decreto Presidencial 679 states the President's
  «indicaciones», without saying whether a case is among them.
- No text states a term. The electoral laws give the members' mandate to the elective posts
  within the organs of People's Power, and the reader does not count the Fiscal General among
  them.
- Between 10 April 2019 and the election of a President, who proposes is open.
- In an exceptional situation the Defence Council instructs; from 2019 it also takes the powers
  of the other organs (article 218), so the Assembly is not stated to elect or revoke.

## Days in force

Ley No. 160 is held from 10 May 2023 on press reports, not on a day an official text states. No
case is dated between the two days its count allows.

## Cases

29 cases were written from the text alone and committed before the encoding was opened. 28 hold,
and 1 was withdrawn. One case, `r518e_removal_by_one_vote`, was added after the encoding was read,
in the place of the withdrawn one, so it is not blind: `Cases.lean` holds 29 cases, and all hold.

As first committed, the seven helpers called `cell.answer` with the local facts, which does not
type-check: `answer` takes the topic's facts. The reader's stand-in cell gave `answer` the wrong
signature, so it did not show this, and `owl review --score` then listed 26 cases as holding,
which meant nothing. After the encoding was opened, the call alone was changed, to
`(cell.fire d f).2`, and no theorem of the 29. The review is one commit, since the first one did
not build.

The mutation check made 8 of 22 possible changes, and the cases noticed all 8.

## Mismatches

`r518e_removal_unchanged`, withdrawn: it said that the way to remove the Fiscal General in 2024 is
that of 1998, and the cell counts the vote of 2024 on the valid votes and that of 1998 on the votes
cast. Article 18.1 of Ley No. 131 asks a simple majority of votes for every decision, and no text
says on what base a secret vote is counted: article 110 gives only its form. Counting it on the
votes cast would be a choice too. Article 108 is the only rule in that law on how the Assembly's
votes are counted, and the cell says under Choices that it reads the secret vote by it, and lists
the base among its own readings left to a person. The maintainer judged it no fault.

## A point for a person

From 16 January 2020 the cell counts the Assembly's vote to revoke as more than half of the valid
votes, on article 108 of Ley No. 131. That article says how the ordinary vote is run: «La votación
ordinaria se realiza levantando la mano», and a proposal is approved «si obtiene el cincuenta (50)
por ciento más uno (1) de los votos válidos emitidos por los diputados presentes». Article 22 has
the Assembly elect and revoke «mediante votación directa y secreta», and article 23 sends
designations and substitutions to the ordinary vote. The words of article 108 do not name the
secret vote. The reading not taken is that the base of a secret vote stays «mayoría simple de
votos», as in article 110 a) of the Constitution and article 18.1 of the law, which the cell counts
as votes cast until 15 January 2020.

## Citations

The cell's 57 citations quote words that are in their snapshots, checked by script at the pin.
They support the parts that rest on them. That article 108 of Ley No. 131 gives the base of the
secret vote to revoke is the cell's reading, the point for a person above.

## Classes

- A holder in office on 1 January 1998 who stays (Ley No. 83, first special provision): branch
  `kept-on-in-1998`.
- An exceptional or disaster situation (Constitution of 1976, article 101; Ley No. 75, articles
  10, 13 and 25; Ley No. 83, article 9.5; Constitution of 2019, article 218; Ley No. 131, article
  236; Ley No. 160, article 15): branch `exceptional-situation`.
- A vacancy between the Assembly's sessions: the Council of State may only suspend (Constitution,
  article 122 k); Ley No. 160, article 22.2), so the general branch answers.
- A temporary substitute (Ley No. 83, article 13; Ley No. 160, article 23): not the chief
  prosecutor.
- A deputy of the Assembly, prosecuted only with an authorization: not an instruction.
- Deputy and military prosecutors: left out by the topic.

## Not checked

The official editions were not compared with the mirror's texts. The Reglamento of 1978, Ley No.
4 of 1977 and the Defence Council's regulation are not in the mirror.

«El cincuenta por ciento más uno» of article 108 is written by the cell as more than half. For an
odd number of votes the words taken one by one ask one vote more. The reading does not raise it.
