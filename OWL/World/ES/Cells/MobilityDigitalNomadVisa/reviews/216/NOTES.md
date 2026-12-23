# Spain's remote work visa: review 216

A dual-model reading, assigned by issue #216 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Mobility/DigitalNomadVisa/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 61, 62 and 74 bis to 76 of the Ley 14/2013 and its twentieth additional and thirteenth final provisions. `Local.lean` names seven facts beyond the topic's and, in its comments, the provision each comes from and that article 61.2 has two wordings. So the reader knew the classes the author had found before the search.
- The text mirror at the pinned commit `73bd99dad123`.

`main`'s log was not listed for this cell. The cell has no earlier review.

The searches of the mirror, in `ES` at `73bd99dad123`:

1. Every norm: `teletrabajo de carácter internacional` and `teletrabajador`. Only articles 61, 74 bis, 74 quater and 74 quinquies of the Ley 14/2013.
2. Every norm: `visado`, `extranjer`, `a distancia`, `teletrabaj` and `14/2013`. No other law in the mirror sets a permit for remote workers.
3. The list of norms, for the Organic Law 4/2000 on foreigners, its regulation, and instructions under the twentieth additional provision. The mirror holds none of them.
4. Read in every wording: articles 61, 62, 68 to 76 and the additional, transitional and final provisions of the Ley 14/2013 that touch the section.

## Provisions found

All are of the Ley 14/2013 (`boe-a-2013-10074`).

- Article 74 bis, from 23 December 2022. 1: the permit is for a national of a third State who works at a distance, by computer and telecommunications only, for companies outside Spain. An employee may work only for those. A self-employed professional may also work for a company in Spain, up to 20 per cent of the whole. 2: who may ask is a qualified professional with a degree of a university «de reconocido prestigio», vocational training or a business school «de reconocido prestigio», or three years of experience.
- Article 74 ter: beside the general requirements of article 62, a year of real activity of the company, proof that the work can be done remotely, and a relation of at least the last three months.
- Article 74 quater: the visa, for foreigners who do not reside in Spain, of a year at most. Article 74 quinquies: the authorisation, for foreigners who are in Spain regularly or came with the visa, of three years at most.
- Article 62.3: the general requirements: not irregularly in Spain, older than 18, no criminal record, not listed as one to refuse, health insurance, sufficient means, the fee. Article 62.6: the police are asked about the risk. Article 62.7, from 10 May 2023: a permit is refused, revoked or not renewed where the person may be a threat, «de así valorarlo el órgano competente para resolver», on a report.
- Article 61.2: who the section leaves out. Until 9 May 2023, citizens of the Union and foreigners to whom the law of the Union applies as beneficiaries of free movement; from 10 May 2023, citizens of the Union and foreigners with equivalent rights under agreements of the Union.
- Article 76.1: twenty days to decide the authorisation, and silence grants it. Article 75.5: ten working days for a visa.
- The twentieth additional provision: the competent bodies may issue instructions with the specific requirements, and the thresholds of the means are tied to the minimum wage. It gives no figure.
- The thirteenth final provision, from 4 September 2018: the Organic Law 4/2000 applies to what this law does not say.

## Classes found in the text

- An applicant with a title only, or with three years of experience only, or with neither.
- An applicant aged 17 or less.
- An applicant whose relation with the company is shorter than three months.
- An applicant without the means, or who fails another requirement of articles 62.3 and 74 ter.
- An applicant already in Spain regularly, who asks for the authorisation.
- A citizen of the Union, and the foreigners that each wording of article 61.2 leaves out.
- From 10 May 2023, an applicant who may be a threat.
- A professional who also works for a company in Spain, within or above 20 per cent. `Local` has no fact for them. The topic's question is about work for employers or clients abroad.
- Family members, whom the topic leaves out.

## Points the text leaves open

- Whether the law binds the authority to grant the permit to the standard applicant. Article 61.1 says that entry «verán facilitada», article 76.1 has silence grant the authorisation, and no text says in terms that a visa must be given. The cases pin only that the standard applicant is not refused.
- The figure of the income, and whether that part is delegated to the bodies that issue the instructions, or a gap for those instructions. The cases pin that no figure is given.
- An applicant aged exactly 18, under «Ser mayor de 18 años».
- Whether an applicant who fails a requirement may still ask, and is refused. The cases on requirements speak of the grant alone. The case on neither title nor experience speaks of who may ask, since article 74 bis.2 does.
- A possible threat before 10 May 2023.

## Cases

Twenty-four cases were written from the text alone, before the encoding was read: the day before the cell; the standard applicant on the first day and in 2026; and one or two for each class above that `Local` has a fact for, on each side of its limit.

Before the commit that holds them, the cases were type-checked against an empty stand-in cell, with the cell's `Local` module built and nothing else of the cell.

## After the encoding was read

The cell was first read as it stood at `7597a8e3`. Of the twenty-four blind cases, twenty-three held on it, and they hold on the cell as pull request 334 amended it. They are in `Cases.lean` as they were written. One is withdrawn, with the applicant it alone used.

Where the reader had left a point open, the cell answers so:

- The grant of the visa is a gap, for the Reglamento (UE) 265/2010 and the Organic Law 4/2000, which the mirror does not hold. The grant of the authorisation to one who meets the requirements was yes, on article 76.1. The amendment made it a gap: see the next section.
- The income is a gap for the instructions.
- An applicant aged 18 meets article 62.3 b), since a person of 18 is over 18 on every day but the birthday.
- One who fails a requirement may still apply, and is refused. One with neither a title nor three years may not apply.
- A possible threat before 10 May 2023 changes nothing, since no text in the mirror gave that ground.
- For the classes of article 61.2 the whole answer is not applicable.

The reader finds each of these supported by the text, but for the grant of the authorisation as it was before the amendment.

## The amendment

The reader sent the maintainer one point that no case pins. The cell gave the authorisation to one who meets every requirement of the Act, and named the instructions of the twentieth additional provision as a gap for the income alone. The provision lets the competent bodies issue instructions «con los requisitos específicos que deberán cumplir los solicitantes de los visados y autorizaciones de residencia», and the mirror does not hold them. The maintainer found that the cell needed a fix, and pull request 334 amended it.

The review now reads the cell on `main` after the amendment, at the commit that `review.toml` names. The pin of the mirror moved in the same days, from `73bd99dad123` to `3b2bfb20d517`, and changed no provision of this cell.

The reader read the amendment against the text:

- `authorisation`, in both versions: the grant is a gap for the instructions. The wording of 23 December 2022 speaks of the visas and authorisations «a los que se refiere esta ley», and that of 10 May 2023 of those «regulados en la sección 2.ª del título V». Article 74 quinquies is in that section, so each wording reaches the authorisation. The text supports it.
- `visa`, `short-remote-work`, `threat` and `recognised-standing`: the same gap joins each point already in the way, for the visa and for the authorisation. The text supports it.
- `under-age`, `income-too-low` and `requirement-unmet` still refuse. Articles 62.3 and 74 ter ask for each requirement, and the instructions hold what applicants must meet, not what they may leave out. The text supports it.
- `no-route` and the classes of article 61.2 are as they were.

The reader found no fault in it.

## Mismatches

- `r216_two_months_of_the_relation_are_not_enough`: withdrawn. Article 74 ter c) and d) count the months of the relation with the company, and the topic's fact counts the months of remote work, which may be fewer.

## Cases written after the encoding was read

Six cases stand under a heading of their own at the end of `Cases.lean`. They were written after the encoding and the amendment had been read, so they are not blind. They ask what stands in the way of the grant for the authorisation, the visa, two months of remote work, a degree alone and a possible threat, and whether a failed requirement still refuses an applicant in Spain. Each asks on 9 and 10 May 2023, and the first two also on 23 December 2022 and in 2026. All six hold.

## Provisions that only one side found

None of the author's: every snapshot the cell cites is in the reader's list. Two of the reader's; `review.toml` says why neither changes the answer.

## Citations

Each of the cell's thirty-four quotes was searched for in its snapshot at the pinned commit, with runs of white space taken as one space. Each is there, and no snapshot is a marker. Each quote supports what rests on it: articles 61.1 f) and 74 quater and quinquies, the two permits; article 61.2 in each wording, the classes left out; article 74 bis.2, who may apply; article 62.3 and article 74 ter, the requirements; article 62.7, the threat; articles 75.4 and 76.1, the visa's law and the silence that grants; the twentieth additional provision, the instructions, on which the grant now waits too, and the thresholds; and the thirteenth final provision, the law that applies to what this one does not say.

## Classes

- Three years of experience or more, with or without a title, abroad: the general branch, `visa`.
- A title and fewer than three years: `recognised-standing`.
- Neither: `no-route`.
- Under 18: `under-age`.
- An income under the minimum: `income-too-low`.
- Another requirement not met: `requirement-unmet`.
- Fewer than three months of remote work: `short-remote-work`.
- In Spain regularly: `authorisation`, whose grant waits for the instructions since the amendment. It added no class.
- A citizen of the Union: `union-citizen`.
- A foreigner with free movement under the law of the Union: until 9 May 2023, `free-movement`; from 10 May 2023, no class of its own in the text, and the other branches answer.
- A foreigner with equivalent rights under an agreement: from 10 May 2023, `equivalent-rights`; before, no class of its own in the text.
- A possible threat, from 10 May 2023: `threat`.
- A professional who also works for a company in Spain: not encoded. The notes say that the 20 per cent limits what the holder may do, and not who may apply. The topic asks about work for employers or clients abroad.
- Family members: left out by the topic.

## Points the cell's files could say

- In `Encoding.lean`, the comment on `authorisation2022` still says that the Act grants the authorisation on the requirements, and by silence. The comment on `instructions` still speaks of the minimum income alone. Neither is part of an answer.

## The mutation check

`owl review --mutants`, the default run, on the amended cell with all twenty-nine cases, found twenty-five places to change and made eight changes. All eight were caught.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The Organic Law 4/2000 and its regulations, the Reglamento (UE) 265/2010, and any instructions under the twentieth additional provision, which the mirror does not hold.
- The laws that made the wordings of 23 December 2022 and 10 May 2023, for transitional rules of their own. The mirror does not hold them.
- The seventeen changes that the default mutation run did not make.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Opus 5.6: two models of one family, and where they agree, the agreement of two models of one family is weaker evidence than that of two families.
