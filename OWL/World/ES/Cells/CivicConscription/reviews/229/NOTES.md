# Spain's conscription: review 229

A dual-model reading, assigned by issue #229 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. The cell was written with Claude Opus 5.5. This file was written in two steps: the sections down to "Cases" with the provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened, and the sections after it once the cases had been run. The sections after "Cases" were brought in step with the cell on 23 December 2026, once pull request 329 had amended it.

## Read before the cases

- The topic's module, `OWL/Topics/Civic/Conscription/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The first names article 30 of the Constitution, article 29 of the Organic Law 5/2005 and articles 122, 123 and 136 of the Law 39/2007, and gives the first day as 1 January 2008. The second says that the answer turns on no fact. So the reader knew, before the search, which provisions the cell names and that it has no exception.
- The text mirror at the pinned commit `73bd99dad123`, whose folder `ES` holds 51 norms.

Nothing else of the cell was seen: no encoding, case, note, review or pull request, and `main`'s log was not listed. The reader had read the citizenship-by-birth cell (review 213) before this one in the same session; it says nothing of military service.

The searches of the mirror, in `ES` at `73bd99dad123`, every norm:

1. `servicio militar`, `militar obligatorio`, `obligaciones militares`, `objeción de conciencia`, `prestación social`, `reservistas obligatorios`, `reclutamiento` and its forms, `reemplazo`, `servicio civil`, `deber de defender`, `movilización`. The hits that bear on the question are article 30 of the Constitution, article 29 and the repealing provision of the Organic Law 5/2005, and articles 122, 123 and 136 to 140, the repealing provision, the eighth and ninth final provisions and the eleventh transitional provision of the Law 39/2007. The others count past service for a pension or a post, or punish its refusal: articles 527 and 604 of the Penal Code, whose last wordings in the mirror, of 24 May 2002, are marks of repeal. Classes found: those listed below.
2. `reservista`, every norm: articles 122 to 140 of the Law 39/2007, read in full or for the persons they name, and provisions on benefits.
3. The norm entries of the manifest, for titles with `servicio militar`, `objeción de conciencia`, `reservista`: they record the Law 22/1998 on conscientious objection, the Law 8/2006 on troops and the Real Decreto 383/2011 on reservists, and the mirror holds no snapshot of them.

## Provisions found

- The Constitution, article 30.1: «Los españoles tienen el derecho y el deber de defender a España.» Paragraph 2 leaves to the law the military obligations and the causes of exemption from compulsory service. Article 8.1 sets up the armed forces.
- The Organic Law 5/2005, article 29 a): from that right and duty, the further incorporation of citizens is «en la forma que establezca la ley, mediante la incorporación a las Fuerzas Armadas de los reservistas que se consideren necesarios». Its repealing provision, 1 b), repeals the Organic Law 13/1991 on military service, from 8 December 2005.
- The Law 39/2007, article 3: the Spanish serve professionally as career, complement or troop soldiers, each by their own engagement.
- Article 122.1: reservists are the Spanish who, «en aplicación del derecho y deber constitucionales de defender a España, pueden ser llamados a incorporarse a las Fuerzas Armadas»; 122.2 b): compulsory reservists are those declared so.
- Article 123.2: where the professional forces and the voluntary reservists will not be enough, the Council of Ministers asks the Congress to authorise the general declaration of compulsory reservists, and may then agree their incorporation. 123.3: the agreement fixes the numbers and the longest time of service.
- Article 136.1: once authorised, the Government sets by royal decree the rules for the declaration, «que afectará a los que en el año cumplan una edad comprendida entre diecinueve y veinticinco años». 136.4: the causes that allow a person's incorporation to be suspended, of gender among them, are left to regulation.
- Article 138: a compulsory reservist who declares a conscientious objection is assigned only to organisations of general interest where no arms are used. Article 139.2: one may be excluded for physical or mental limits.
- The repealing provision of the Law 39/2007 repeals the Law 17/1999, save what it lists, the Law 50/1969 on mobilisation and the Law 48/1984 on objection. Its twelfth final provision: «La presente ley entrará en vigor el 1 de enero de 2008.» Its eleventh transitional provision ends the temporary reservists on 30 June 2009.

## Classes found in the text

- Those who in the year reach an age outside nineteen to twenty-five: article 136.1 lets no declaration reach them, so the kept duty is not theirs.
- Conscientious objectors, article 138, and those with physical or mental limits, article 139.2: how a declared reservist is assigned or excluded. Neither rule applies until a declaration, and while no one is called up the answer has no part for the groups excused.
- Women: «los españoles» draws no line. Causes «de género» may suspend an incorporation, by a regulation the mirror does not hold.
- Voluntary reservists, those of special availability, and temporary reservists until 30 June 2009: duties taken on by an engagement or after service, which the topic leaves out as reserve duties.
- Foreigners, article 3.5: only by engagement. The question is about citizens.

`Local.lean` has no fact, so no case can be written on any of these.

## Points the text leaves open

- Whether this is `suspended` or `voluntary` is a reading. No basic service exists since the repeal of the Organic Law 13/1991, and the topic leaves out reserve duties «after the basic service». But the compulsory reservist of article 122.2 b) has done no service before: it is a first call to serve, kept in the law and applied to no one until the Congress and the Government act. That is what the topic defines as `suspended`, and `voluntary` means that there is no duty to serve, which article 122.1 contradicts. The reader takes `suspended`.

## Cases

Ten cases were written from the text alone, before the encoding was read: the duty of men and of women on the first day, on 30 June 2009 and in 2026; that both are the same; that nothing is left open on the first day and in 2026; and the day before the cell's first day.

## After reading the encoding

All ten cases hold, as they were written. The cell takes the reading the reader took, `suspended` for men and for women, on the same articles, and its notes give the other reading, `voluntary`, and why it is not taken.

## The amendment

The cell was first read as merged at `34b53a72`. It then had no branch for those whom article 136.1 of the Law 39/2007 leaves outside a declaration, and the reader sent that to the coordinator as a finding. Pull request 329 gave them the branch `fuera-de-edad`, on the fact `outsideAges`, and the review now reads the cell on `main` at `16f257d9`. The ten blind cases hold on the amended cell with no change.

The branch was read against the text. Article 136.1 limits the declaration to «los que en el año cumplan una edad comprendida entre diecinueve y veinticinco años», and the fact is stated in the same words, by the age reached in the year and not the age on the day. Article 3.1 gives the Spanish a professional engagement and sets no duty. No other provision found keeps a military duty for those outside the ages, so `voluntary` follows for men and for women, by the topic's rule on silence. Both articles have one wording from 1 January 2008, so the branch has the days of the cell's one version. It is the only exception, so nothing overlaps it.

## Cases written after the encoding was read

The five cases under "After the amendment" in `Cases.lean` were written after the encoding had been read, so they are not blind. They pin the class outside the ages on the first day, on 30 June 2009 and in 2026, the class within them on the first day and in 2026, and the day before the first. The answer changes on no other day. All five hold.

## Mismatches

None. No blind case failed: the finding was of a class that no case could state while `Local` had no fact.

The reader first sent the classes of articles 136.4, 138 and 139.2 as well. The coordinator answered that they operate only once a declaration is made, so that on every day the cell covers their answer is `suspended`, and that the topic puts the groups excused inside `compulsory`. The reader agrees, and the list below says so.

## Citations

Each of the cell's six quotes was searched for in its snapshot at `73bd99dad123`, runs of white space taken as one space. Each is there once, and every snapshot is `in-force`. Article 30.1 of the Constitution, article 29 a) of the Organic Law 5/2005 and article 122.1 of the Law 39/2007 support that the duty is kept; article 123.2 supports that no one is called up until the Council of Ministers and the Congress act; article 136.1 supports whom a declaration would reach; article 3.1 of the same law, which the amendment added, supports that the others join by an engagement.

The cell's first searches name the mirror's commit `9d06deb`, of 33 norms, and the amendment's names the pin. The reader's searches at the pin, of 51 norms, find no other duty to serve.

## Classes

- Article 136.1 of the Law 39/2007: a declaration reaches «los que en el año cumplan una edad comprendida entre diecinueve y veinticinco años». Whoever reaches another age in the year has no duty kept for them, so the answer is `voluntary`: `fuera-de-edad`.
- Article 138: those who declare a conscientious objection «sólo podrán ser asignados a organizaciones con fines de interés general en las que no se requiera el empleo de armas». Until a declaration is made they are called up no more than others: the text gives this class no different answer.
- Article 139.2: those excluded «por limitaciones psicofísicas», by a table left to regulation. The exclusion comes after the activation of a declared reservist: the text gives this class no different answer.
- Article 136.4: those whom a cause «de carácter personal, profesional, de género o de otra índole» lets have their incorporation suspended. It too supposes a declaration: the text gives this class no different answer.
- Women: article 122.1, «los españoles». The text gives this class no different answer, save for the causes of article 136.4.
- Voluntary reservists, article 122.2 a), and those of special availability, article 122.3: reserve duties, which the topic leaves out.
- Foreigners, article 3.5: the question is about citizens.

## The mutation check

`owl review --mutants`, the default run, on the amended cell found two places and made two changes: the first day and the condition of `fuera-de-edad`. Both were caught.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado: the mirror's snapshots are cut from the consolidated text.
- The regulation on reservists, the Real Decreto 383/2011, the Law 8/2006 on troops and the Law 22/1998 on conscientious objection: the mirror records them and holds no text of them. The Law 22/1998 is recorded as in force, and the cell's notes do not name it; article 138 of the Law 39/2007 governs the objection of a compulsory reservist.
- Articles 150 to 155 and 160 to 162 of the Law 17/1999, still in force, which the cell's notes say a reviewer read in the gazette.
- Independence beyond what this file says: the cell was written with Claude Opus 5.5 and read with Claude Opus 5.6, two models of one family, whose agreement is weaker evidence than that of two families.
