# Cuba's state religion: review 569

A cross-read, for issue 569, from an account that did not write the cell. The cell is read with
Claude Sonnet 5.6. The blind provisions and cases were written before the review job assigned the
issue.

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, and the
texts of the mirror at the pin `2c62d6075dddaf0139ee2dca9c03ba61e6ac0010`, searched for this
reading.

What I knew before I began: the header comment of `cell.toml` names articles of the Constitution
and of the electoral, court and labour laws, so the search did not start blind to those. I had
read an earlier revision of this cell, in review 422. I did not open the earlier review folder
again, or list `main`'s log or read a commit message, issue or pull request of the cell.

## Provisions found

- Constitution: article 15, a secular State, religious institutions separate from it; 32 b), lay
  teaching; 42, no discrimination for religious belief; 57, freedom to profess or not; 80 h),
  citizens hold public office; 127, what the President must be, with no belief among it.
- Ley 127, article 11; Ley 140, article 59; Ley 160, article 60; Ley 158, article 45: what those
  who are elected or appointed must be. None names a belief.
- Ley 116, article 2, and Ley 189, articles 11 and 316: no discrimination for religious belief at
  work, and a discriminatory requirement for a post is discrimination.
- Codigo Penal, article 388: obstructing equal rights for religious belief is an offence.
- Ley 54, article 2: the law on associations leaves religious ones out.

The cell cites thirteen that my list did not have, and my list has six that the cell does not
cite. Each is in `review.toml`. None changes an answer.

## Points left open

None pinned. Before reading the encoding I took article 42 to forbid a requirement of belief for
an office, and did not leave room for the other reading that the cell states.

## Cases

Nine cases were written from the text alone: that there is no official religion, on the
Constitution's first day and on the day of this reading, and that no office requires a belief, on
seven days. The two on the religion hold. The seven others failed and were withdrawn. Seven cases
were written after reading, on the same days: each asks that the requirements of belief have both
a point left to a person and written law missing. All nine cases in `Cases.lean` hold.

## Mismatches

Seven, all withdrawn: `r569_first_tests_answer`, `r569_electoral_before_answer`,
`r569_electoral_after_answer`, `r569_courts_answer`, `r569_prosecutor_answer`,
`r569_labour_answer` and `r569_today_tests_answer`. On each day the cell leaves the requirements
undetermined. Article 42 forbids discrimination for religious belief, but no article speaks of a
belief as a requirement for an office, and articles 57 and 80 are exercised as the law says, so
the words allow two readings and each case picked one. No pull request changed the cell.

## Citations

The cell's 24 quotes were compared, each with its snapshot at the mirror's pinned commit
`2c62d6075ddd`, with runs of white space taken as one space: all are there, and each supports the
part of the rule that rests on it.

## Classes

The topic's module names none, and I found no provision that answers differently for a class of
person or case. Every day is in the general branch of its version: `secular-state`,
`secular-state-since-ley-127`, `secular-state-since-ley-132`, `secular-state-since-ley-140` and
`secular-state-since-ley-189`. The question asks for one list of every office that requires a
belief, so the offices are not classes.

## Mutants

`owl review --mutants` made 5 changes, each to a first day, and all 5 were caught.

## After reading the encoding

No fault found that changes an answer.

The cell's notes are out of date on two points, and neither changes an answer. They say that the
mirror does not hold the Penal Code before 29 November 2022, Ley 62 of 1987, and that whether it
punished discrimination for religious belief was not checked. At the pin of this reading it is
held: article 295.1 punishes discrimination for sex, race, colour or national origin, and does not
name religion. They also say that the regulation to which article 60 f) of Ley 160 leaves the
entry of prosecutors is not in the mirror. Decreto Presidencial 679/2023, `goc-2023-871-o100`,
now is: articles 73 to 76 govern that entry, and none of its provisions found by the words for
religion, belief, church or worship names a belief.

That article 42 does not by itself settle every office is a reading of its words, which the cell's
notes name with the other one. I accept it.

## Not checked

- The quotes were compared with the mirror's text, not with the Gazette's files or their scans.
- The cell's searches were not run again in full.
- Decreto-Ley 67 of 2022 and the other laws that the cell's gaps name are not in the mirror and
  were not read.
- The first day of Ley 160 rests on a press report, as `SOURCES.md` says. No answer of my cases
  turns on it.
