# Cuba's incompatible offices: review 538

A cross-read of the amended cell for issue 538, at the commit in `review.toml`.

## Read before the cases

I had read the earlier revision of this cell, its `Encoding.lean`, `Cases.lean` and `NOTES.md`, in a
first reading for the same issue, so no case here is blind to it. That reading found that the holder
of both presidencies still needs an answer of their own from 10 April 2019, while both offices go on,
and I was told that the cell is amended for it. Before these cases I also read the topic's module,
the cell's `Local.lean`, whose comment on `bothCouncils` now says so, and `cell.toml`, and the mirror
at the pin, `2ec1fe8d0637`. I did not open the amended files.

## Provisions found

The list is in `review.toml`. It keeps the first reading's and adds the second transitional
provision of the Constitution of 2019, which has the new President elected within three months of the
electoral law, and the first transitional provision of Ley No. 127/2019, which on 13 July 2019 still
has the President of the Consejo de Estado and de Ministros propose.

## Cases

The 21 cases of the first reading that held are carried over. The 4 that were withdrawn are not. 6
new cases pin that a holder of both offices has no settled answer on a seat in the Assembly, from
the law that the mirror does not hold: in 2005 and 2015, and on 10 April, 1 June, 13 July and
1 August 2019.

## After reading the amended files

The cases were committed before the amended files were opened. All 27 hold, the 21 carried over and
the 6 new ones.

## Mismatches

None. The point of the first reading is amended: `both-councils` goes on from 10 April 2019, in the
version that ends on 15 January 2020, with a `human` blocker and the gap on the Constitution of 1976
on the seat.

The cases catch each of the 8 changes that `owl review --mutants` made to the cell.

## Citations

The 20 quotes are in their snapshots at the pin. The two new ones, article 107 and the second
transitional provision of the Constitution of 2019, say what the branch takes from them.

The cell's searches were made at `4946b5e`, of 57 norms. The one norm added since,
`goc-2022-862-o94`, on the execution of sentences, names no office that a member of the legislature,
a minister or a judge may not hold.

## Classes

- A minister with no rule of their own: may be a deputy. The general branch of each version.
- A professional judge in a permanent post: a gap before 1998; a deputy from 1998 and no minister
  until 24 September 2026; from 25 September 2026 the seat is a gap and the government a person's
  point. The general branches.
- The Prime Minister: must be a deputy from 10 April 2019. `prime-minister`.
- A lay judge: a deputy under Ley 82, `noRule` from 2022; no rule on the government. `lay-judge`,
  and before 1998 the general branch's gap.
- A non-permanent substitute under Ley 82: may be a deputy; the government is a person's point.
  `substitute-judge`.
- The president of the Tribunal Supremo Popular before 1998: may be a deputy. `top-court-president`.
- A holder of an office in both councils: a gap on the seat until 9 April 2019, and from then, while
  the offices are still held, a person's point with that gap. `both-councils`.

No provision I found gives another class a different answer.

## Not checked

The mirror's transcriptions of the scanned gazettes against the images. The day on which the new
Council of State, President and Council of Ministers took office, which no text I found states.
The Constitution of 1976 and the Reglamentos of Ley 82 and Ley 140, which the mirror does not hold.
