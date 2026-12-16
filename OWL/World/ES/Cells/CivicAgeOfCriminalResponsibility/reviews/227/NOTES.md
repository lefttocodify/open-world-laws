# Spain's age of criminal responsibility: review 227

A dual-model reading, assigned by issue #227 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Civic/AgeOfCriminalResponsibility/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 1 and 3 of the Ley Orgánica 5/2000 and article 19 of the Penal Code, and gives the first day as 13 January 2001. `Local.lean` says that the rule turns on no fact beyond the standard question. So the reader knew which articles the cell names, its first day, and that it has no exception, before the search.
- `docs/cells.md` and the skills, for the rules. They say nothing of this cell.
- The text mirror at the pinned commit `73bd99dad123`. Its folder `ES` holds the Organic Law 5/2000 on the criminal responsibility of minors (`boe-a-2000-641`), the Penal Code of 1995 (`boe-a-1995-25444`) and the Organic Law 9/2000 (`boe-a-2000-23661`), among 51 norms.

Seen before the cases: nothing of this cell's encoding, cases, notes or pull requests. It is the second reading of the session, after review 198 of the voting-age cell, which shares no provision with this one. `main`'s log was not listed for this branch.

The searches of the mirror, in `ES` at `73bd99dad123`:

1. Every norm: `catorce años`, `14 años`, `dieciséis años`, `16 años`, `doce años`. Outside the Civil Code, the Workers' Statute and the General Social Security Act, the hits are the ages of victims in offences of the Penal Code, retirement and career ages in other laws, and, in the Organic Law 5/2000, articles 1, 3, 9, 11, 23 and 25, its fourth additional provision and its transitional provision. Classes found: those under fourteen, article 3; those of sixteen and seventeen, for whom article 9 as first worded, article 10 from 5 February 2007 and the fourth additional provision allow longer measures, which is not another age of responsibility.
2. Every norm: `responsabilidad penal del menor` and its forms, `menores de catorce`, `menores de dieciséis`, `menores de dieciocho años no`, `inimputab`, `exento de responsabilidad criminal` and its forms. The hits that bear on the question are articles 19, 20 and 69 of the Penal Code, its seventh final provision, its twelfth transitional provision and its repealing provision; the Organic Law 9/2000; and articles 95 and 96 of the Judiciary Act, on the courts for minors. Classes found: those of eighteen to twenty, article 69 of the Penal Code and article 4 of the Organic Law 5/2000 as first worded, below.
3. Read in full, in every wording the mirror holds: articles 1 to 5 and 9 of the Organic Law 5/2000, its fourth additional provision, its seventh final provision and its transitional provision; articles 19 and 69 of the Penal Code, its seventh final provision, its twelfth transitional provision and its repealing provision.

## Provisions found

- The Organic Law 5/2000, article 1.1, wording of 13 January 2001: «Esta Ley se aplicará para exigir la responsabilidad de las personas mayores de catorce años y menores de dieciocho por la comisión de hechos tipificados como delitos o faltas en el Código Penal o las leyes penales especiales.» Responsibility is asked from fourteen, for every act that the Penal Code or a special penal law makes an offence: the paragraph has no list of offences.
- The same article, wording of 5 February 2007: paragraph 1 is kept word for word; the former paragraphs 2 and 4, on those of eighteen to twenty, are gone.
- The Organic Law 5/2000, article 3, wording of 13 January 2001, the only one: «Cuando el autor de los hechos mencionados en los artículos anteriores sea menor de catorce años, no se le exigirá responsabilidad con arreglo a la presente Ley, sino que se le aplicará lo dispuesto en las normas sobre protección de menores previstas en el Código Civil y demás disposiciones vigentes.» Under fourteen there is no responsibility, whatever the act; what applies is the protection of minors, which the topic leaves out.
- The Organic Law 5/2000, article 5, wording of 13 January 2001, the only one. Paragraph 1: minors are responsible under the law when they have done the acts of article 1 and no ground of exemption of the Penal Code applies. Paragraph 3: «Las edades indicadas en el articulado de esta Ley se han de entender siempre referidas al momento de la comisión de los hechos».
- The Penal Code, article 19, wording dated 13 January 2001, the only one: «Los menores de dieciocho años no serán responsables criminalmente con arreglo a este Código. Cuando un menor de dicha edad cometa un hecho delictivo podrá ser responsable con arreglo a lo dispuesto en la ley que regule la responsabilidad penal del menor.» The Code itself calls what the Organic Law 5/2000 asks of a minor «responsabilidad penal».
- The Penal Code, seventh final provision, wording of 24 May 1996: «queda exceptuada la entrada en vigor de su artículo 19 hasta tanto adquiera vigencia la ley que regule la responsabilidad penal del menor a que se refiere dicho precepto».
- The Organic Law 5/2000, seventh final provision, paragraph 1: «La presente Ley Orgánica entrará en vigor al año de su publicación en el "Boletín Oficial del Estado". En dicha fecha entrarán también en vigor los artículos 19 y 69 de la Ley Orgánica 10/1995, de 23 de noviembre, del Código Penal.» The day is one that has to be counted, so the day is the mirror's: it dates the law's first wordings, and article 19 of the Code, 13 January 2001.

Read and not listed:

- Article 69 of the Penal Code and article 4 of the Organic Law 5/2000 as worded until 4 February 2007, on applying the minors' law to those of eighteen to twenty. That is the age from which adult rather than juvenile criminal law applies, which the topic leaves out.
- Article 9 of the Organic Law 5/2000 as first worded, its article 10 as worded from 5 February 2007, and its fourth additional provision, repealed from 5 February 2007: longer measures for those who had reached sixteen, and special rules for terrorism and other serious offences. They change the measure, not the age from which responsibility is asked.
- Article 20 of the Penal Code, on exemptions for mental disorder and the like, which are not ages.
- The Penal Code's repealing provision, which kept articles 8.2, 9.3 and 65 of the Code of 1973 when it repealed the rest, and its twelfth transitional provision, in force until the law on minors. They show that before 13 January 2001 the age rested on the Code of 1973, published by the Decreto 3096/1973, and on the Organic Law 4/1992, which the transitional provision of the Organic Law 5/2000 names; the mirror holds neither, and those days are before the cell.

## Classes found in the text

- Those under fourteen, article 3: no responsibility. This is the minimum itself.
- Those of fourteen to seventeen, article 1.1: responsible under the Organic Law 5/2000 for every offence. The standard answer.
- Those of sixteen and seventeen, article 9 rule 4.ª as first worded, article 10.1 from 5 February 2007 and the fourth additional provision until 4 February 2007: longer measures. The same age of responsibility; no different answer to the topic's question.
- Those of eighteen to twenty, article 69 of the Penal Code and article 4 as first worded: the minors' law may apply to them. Adults are responsible in any case; which law applies is left out by the topic. No different answer.
- Those accused of terrorism and of the other offences of the fourth additional provision, until 4 February 2007, and of article 10.2 after: the same ages, with other measures and, for terrorism, another court. No different answer.

No class of person gets a different age in the texts read.

## Points the text leaves open

- None on the ages. The text says «mayores de catorce años» for those who answer and «menor de catorce años» for those who do not, so a person answers from the day they reach fourteen, by the age at the time of the act (article 5.3).
- The topic's `presumption`: the texts read set no age below which a child is presumed not responsible until the prosecution shows otherwise. Under fourteen, responsibility is excluded, not presumed absent. The topic makes that `noRule`, and the cases say so.

## Cases

Twelve cases were written from the text alone, before the encoding was read:

- in 2026, the minimum is fourteen, the general age is fourteen, there is no presumption, and nothing is left open;
- on 13 January 2001, the same three answers;
- 12 January 2001 is before the cell;
- in 2003, the general age is the same as the minimum, fourteen;
- on 4 and 5 February 2007, each side of the second wording of article 1, the minimum is fourteen, and on 5 February 2007 the general age is fourteen.

Before the commit that holds them, the cases were type-checked against a stand-in cell written from this reading alone, with the cell's `Local` module built and nothing else of the cell.
