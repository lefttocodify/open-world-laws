# Spain's selection of the head of state: review 378

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, the review's templates, Spain's
`SOURCES.md` and `jurisdiction.toml`, and the texts listed below, from the pinned mirror at
`c1094e4b848b6814d4aca3a97ff79b9c6ad5d795`.

Seen before the cases were written, which a blind reading should not have:

- `docs/cells.md`, "A delegated answer, and an interaction record", gives this cell as an example:
  its exception for article 57.3 answers `.delegated (.body .legislature)`. The two cases on
  extinct lines agree with a sentence I had read, so they are not blind on that point. The reading
  of the text under "Choices" is my own argument for it.
- The session's first view of the repository listed the subjects of the last commits on `main`,
  and I ran `git log -1` once. All were about Cuba's cells, none about this one.

Also read: the general entries of this topic in `docs/core.md`, `docs/cells.md` on cases and
reviews, and the assignment comment on the request.

## Provisions found

All from the Constitution (`boe-a-1978-31229`), each in its only wording, of 29 December 1978.

- `articulo-1`: 1.3, the political form of the State is the parliamentary Monarchy.
- `articulo-56`: 56.1, the King is the head of state. 56.3, the King is inviolable, and the
  King's acts are countersigned. Neither says how the holder is chosen.
- `articulo-57`: 57.1, the Crown is hereditary in the successors of Juan Carlos I, by
  primogeniture and representation. 57.2, the titles of the heir. 57.3, once every line called by
  law is extinct, the Cortes Generales provide for the succession in the form that best serves
  Spain's interests. 57.4, a person with a right of succession who marries against the express
  prohibition of the King and the Cortes is excluded, with descendants. 57.5, abdications,
  renunciations and any doubt of fact or law in the order of succession are settled by an organic
  law.
- `articulo-59`: the Regency, for a King who is a minor or unfit. It is exercised in the King's
  name (59.5), so it chooses no head of state. 59.3 lets the Cortes appoint a Regency.
- `articulo-61`: the King, on being proclaimed before the Cortes Generales, takes an oath. The
  proclamation is not an approval of a candidate before a vote.
- `articulo-74`: 74.1, the Chambers sit jointly to exercise the non-legislative powers that Title
  II gives the Cortes Generales.
- `disposicion-derogatoria`: repeals the Law of Succession to the headship of the State of 1947,
  and by clause 3 all that opposes the Constitution.
- `disposicion-final`: the Constitution comes into force on the day it is published in the BOE.

Read and found not to bear on the question: articles 2, 58, 60, 62 to 66, 99 and 167 to 169, the
additional provisions one and two and the transitional provisions eight and nine.

## Searches

- `text mirror, ES at c1094e4, every provision`: Jefe del Estado, Jefatura del Estado, Corona, el
  Rey, Regencia, sucesión en el trono, sucesión a la Corona, Príncipe heredero, Príncipe de
  Asturias, abdica. Outside articles 56 to 65 they find the repeal clause, rules on the military
  posts of the King and the heir, on courts and crimes that protect the Royal Family, and old
  wordings of the Civil Code on nationality that name the head of state. None says how the holder
  is chosen.
- `text mirror, ES at c1094e4, norm entries`: the titles of laws on the Crown. The mirror has no
  text of Ley Orgánica 3/2014, which made the abdication of Juan Carlos I effective, nor of Ley
  62/1969 on the succession. The first is an act under article 57.5 about one abdication, and
  changes no method of choosing. The second is earlier than the Constitution.

## Cases

Nine cases, written from the text: the method by birth on the first day and on the day of
retrieval; nomination and vetting not applicable; a line left answers as the standard question;
the extinct lines left to the Cortes Generales, on both days; and the day before the first day,
for the standard question and for the extinct lines.

## Classes

- Every line called by law is extinct (57.3): the Cortes Generales provide for the succession, in
  the form they see fit. The one class with a different answer and a fact in `Local.lean`.
- An abdication, a renunciation or a doubt about the order of succession (57.5): an organic law
  settles it. My reading: the Crown still passes by birth, and the law settles who is next, which
  is the order of succession that the topic leaves out. No different answer to how the holder is
  chosen.
- A person who married against the prohibition (57.4): excluded from the succession. A condition of
  eligibility, which the topic leaves out. No different answer.
- A minor or unfit King (59): the Regency acts in the King's name. The head of state does not
  change. No different answer.

## Choices

- Article 57.3 is read as leaving the whole answer to the Cortes Generales, not as an election by
  the legislature. It gives the Cortes the succession and leaves them the form, which may or may
  not be a choice of a person by vote, so it fixes no method, no nomination and no vetting.

## Not checked

The consolidated text is for information and is not the authentic text. Ley Orgánica 3/2014 and
any other organic law under article 57.5 were not read.

## After reading the encoding

Everything above was written and committed with the provisions and the nine cases before the
cell's `Encoding.lean`, `Cases.lean` and `NOTES.md`, or the earlier review, were opened. What
follows was written after. All nine cases held on their first run. Where every case holds the
skill asks for two commits, so the blind commit stays in the history.

## Mismatches

None.

## Citations

The cell has five citations, `a56`, `a57`, `a57order`, `a57extinct` and `a66`. Each quote occurs
once, word for word, in its snapshot at the pinned commit, each snapshot is `in-force`, and each
is the only wording the mirror holds of its article.

- `a56` (56.1) shows that the King is the head of state, which the general branch rests on.
- `a57` (57.1, first sentence) supports `hereditary`, and with it nomination and vetting not
  applicable.
- `a57order` (57.1, second sentence) supports that the order of succession settles who reigns.
- `a57extinct` (57.3, whole) supports the exception `lines-extinct` and its delegation.
- `a66` (66.2) supports naming the Cortes Generales as the legislature.

## Classes and their branches

- Every line called by law extinct (57.3): the exception `lines-extinct`, on `extinct`. It
  delegates the whole answer to the legislature, which is this reading of the text too.
- An abdication, a renunciation or a doubt in the order of succession (57.5): the text gives the
  class no different answer to how the holder is chosen. The general branch, `hereditary-crown`.
- A person excluded for a forbidden marriage (57.4), and a Regency (59): the text gives no
  different answer. The general branch, `hereditary-crown`.

The searches over the whole of `ES` at the current pin found no further class.

## The cell's notes

These change no answer, so this reading asks for no amendment for them.

- The notes have no "Classes" section, which the form in `docs/cells.md` now asks for. The one
  exception, `lines-extinct`, would be its line for article 57.3.
- "Searches" records one search, of the Constitution alone at `f0969ee`, and "Left to a person"
  says that the mirror holds only the Constitution for Spain. The mirror at the current pin holds
  many other Spanish norms. The searches above covered them and found none that says how the King
  comes to the Crown.

## The earlier review

Review 64, a dual-model reading, was opened only after the cases had been scored. It reads the
same articles the same way, and lists the same provisions as this reading does plus article 66.

## The mutation check

`owl review --mutants` made two changes, and the cases caught both: the condition of
`lines-extinct` negated (article 57.3 speaks only once every line is extinct), and the cell's
first day moved a day later (the final provision puts it on the day of publication).

## Not checked, added after reading

- The day of publication itself: the final provision gives no date, and 29 December 1978 is the
  mirror's.
- The reading was done with Claude Sonnet 5.6, and review 64 says the cell was written with
  Claude Opus 5.5: agreement between models of one family is weaker than between two families.
