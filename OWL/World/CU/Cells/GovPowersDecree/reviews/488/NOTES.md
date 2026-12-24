# Cuba's decree: review 488

A cross-read, for issue 488, from an account that did not write the cell. The cell was written with
Claude Opus 5.6 and is read with Claude Sonnet 5.6. The blind provisions and cases were written
before the review job assigned the issue.

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean` (one fact: whether an exceptional or
disaster situation is in force), `OWL/World/CU/SOURCES.md`, and Core's `Actor`, `Matter`,
`Among` and `Step`. I did not open the cell's `Encoding.lean`, `Cases.lean`, `NOTES.md`,
`reviews/` or pull requests, or list `main`'s log.

The texts, at the mirror's pinned commit `4c36870364f6`: the Constitution (`goc-2019-406-ex5`)
articles 102, 103, 107, 108, 111, 120 to 124, 128, 133, 136 to 138, 144, 145, 148, 164, 165, 179
and 218; Ley 131/2019 articles 31, 152, 153, 236, 274 to 280, 282, 291 and 293; Ley 136/2020
articles 26 to 28, 33, 36, 37 and 68; the Assembly's rules of 1996 articles 16, 81, 82 and 97;
Decreto-Ley 272/2010 articles 1 to 3, 12 and 13; Ley 75/1994 article 25; and a search of every
Cuban norm for the words of decrees, decree-laws and the force of an act.

## Provisions found

- Constitution art. 122 c): the Council of State issues decree-laws and agreements. Art. 120: they
  go to the Assembly's ratification at its next session. Art. 123: a simple majority of its
  members. Art. 108 f) and g): the Assembly ratifies them, and revokes those that go against the
  Constitution or the laws.
- Art. 107: the Council of State is the organ that the Assembly elects from its deputies, that
  represents it between sessions and carries out its agreements. Art. 103: only the Assembly has
  legislative power.
- Art. 133: the Council of Ministers is the highest executive organ and the Government. Art. 137
  o): it issues decrees on the basis of the laws and to carry them out.
- Art. 128 ñ): the President issues presidential decrees in the exercise of the office's powers.
  Art. 122 h): the Council of State suspends presidential decrees and decrees that go against the
  Constitution and the laws. Ley 136 arts. 26 and 33.
- Art. 218: in exceptional and disaster situations the National Defence Council takes the organs'
  functions, except the constituent power. Ley 131 art. 236: the Assembly and the Council of State
  cease then.

## The point left open

Whether the Council of State is "the executive" of the topic's question. The text calls it the
Assembly's organ (arts. 107 and 120) and the Council of Ministers the executive (art. 133), on
which reading no executive organ makes a measure with the force of an act, and the answer is
`noRule`. But the Council of State legislates with no enabling act, carries out the Assembly's
agreements and holds several executive powers (art. 122), on which reading its decree-laws are
the decrees the topic asks about. The cases pin neither, so they test only what both readings
share: the government's and the President's acts are not decrees; no matter is excluded; no
decree-law stays without the Assembly's approval.

## Cases

Written from the text alone: eleven. Since the point above is open, most are negative: they fail
a cell that names the government or the President as the maker, excludes a matter or says that no
approval is needed, and pass one that answers `noRule` or leaves a part to a person.

## Mismatches

Three of the eleven blind cases hold. Eight failed and are withdrawn, all by my own fault: each
reads a part of a determined answer, so it cannot hold on an answer that is `noRule` as a whole,
which my notes above wrongly said these cases would pass. The cell answers `noRule` in ordinary
times. No fault in the cell follows from them.

## Cases added after the reading

Eight of the eleven blind cases are withdrawn, and two of the three left only test the days the
cell covers, so the blind cases pin almost nothing. Eighteen cases were added, under names that
start with `r488_after_`, after I had read the cell's encoding and notes.
They are not blind, and they agree with the cell by construction.

- Four: the ordinary day answers `noRule` on 10 April 2019, 16 January 2020, 24 December 2020 and
  a day in 2026.
- Eight: the withdrawn statements in the form my notes meant, which `noRule` passes. On `noRule`
  they read nothing, so they add something only against a cell that lists steps or matters.
- Six: in an exceptional situation, on a day in each version, the Defence Council decides, the
  constitution is the one matter excluded and the approval is left to a person.

## Citations

The encoding's 15 citations were compared by script with the mirror's snapshots at the pinned
commit: each quote is in its snapshot. Read against them, each supports the part of the rule that
rests on it. Article 122 c) is quoted for the decree-laws as evidence of the Council of State's.

## Classes

- Constitution arts. 133, 137 o), 128 ñ) and 122 h), and arts. 103, 107, 120 to 123: ordinary
  times, the general branch `no-executive-decree`.
- Art. 218, and Ley 131 art. 236 from 16 January 2020: an exceptional or disaster situation,
  branch `exceptional-situation`.
- Decreto-Ley 272 art. 12 j) and k) (until 21 January 2021): the Council of Ministers' decrees on
  the basis of the laws, the general branch. No other class.
- The other provisions listed give no class a different answer.

## Mutants

Four changes, all caught: the class's condition in each version and the two first days.

## After reading the encoding

- **The blind history.** The commits are squashed into one, since the blind commit does not build
  with the eight cases that fail. The cases were written before the encoding was read.

- **The Council of State.** The cell reads it as part of the legislature and gives the answer on
  the other reading in its notes. My blind notes held both readings. After reading, I find the
  cell's reading the one the words give: article 133 names the Council of Ministers the highest
  executive organ, and articles 107 and 121 make the Council of State the Assembly's organ, with
  no member of the Council of Ministers on it. It is the cell's own reading of the topic's word
  "executive", which its notes say, and a person may judge it otherwise.
- **The National Defence Council.** In a situation the cell reads it as the executive and gives
  the other reading in its notes. It also leaves to a person, with a gap, whether what it makes
  must be approved. No case of mine reaches the matters or the approval in the class.
- The cell's searches name the mirror at `54cce84` with 45 norms. The pin `4c36870364f6` holds 50.
  Of those, Decreto-Ley 272 bears as evidence: its article 12 puts the Council of Ministers'
  decrees under the laws. It changes no answer. No norm that the gap names is held.
- A point for the cell's notes: Decreto-Ley 272 was in force for the first 21 months that the cell
  covers.

## Not checked

The snapshots were not compared with the Gazette's page images. The Reglamento of the National
Defence Council and a law on disaster situations are not in the mirror. No publisher's site was
searched for a later change.
