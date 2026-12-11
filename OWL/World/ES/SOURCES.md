# Spain: source guide

`ES` is the Spanish State. Its written law is published by the Agencia Estatal Boletín Oficial del Estado in the Boletín Oficial del Estado (BOE), the State's official gazette.

The agency's legal notice and help pages say that, since 1 January 2009, the electronic edition of the BOE on the agency's site is official and authentic, and that before that day only the printed edition was. They name Real Decreto 181/2008, de 8 de febrero, which orders the gazette. The BOE's edition is the authoritative text.

The agency also keeps a collection of consolidated texts, «Legislación consolidada», which the text mirror's Spanish snapshots are cut from. A consolidated text is for information only, and each one says so: «Este texto consolidado es de carácter informativo y no tiene valor jurídico».

## Publishers

- Agencia Estatal Boletín Oficial del Estado, official, at `www.boe.es` and `boe.es`, under the licence `es-boe-2024`.

The agency's legal notice names `boe.gob.es` as one of its domains too. Its links take these forms:

- **An item of the gazette:** `https://www.boe.es/buscar/doc.php?id=<reference>`, such as `BOE-A-1978-31229` for the Constitution. The page gives where the item was published («Publicado en»), its section, the department, its reference and its ELI permalink.
- **The consolidated text of a norm:** `https://www.boe.es/buscar/act.php?id=<reference>`.
  - Each of its versions is at `&tn=1&p=<yyyymmdd>`, where the date is the day the BOE published the change that made the version. For example, the Constitution's «Modificación publicada el 17/02/2024» is `https://www.boe.es/buscar/act.php?id=BOE-A-1978-31229&tn=1&p=20240217`.
- **The European Legislation Identifier (ELI)**, which is the permanent link: `https://www.boe.es/eli/es/<type>/<yyyy>/<mm>/<dd>/<number>`.
  - The type is, for example, `c` for the Constitution, `l` for a law and `rd` for a royal decree.
  - The date is the day the norm was signed, not the day it was published.
  - After the address, `/dof` is the text as the BOE first published it. `/con` is the latest consolidated version, and `/con/<yyyymmdd>` is the consolidated version that the BOE published that day.
  - The Constitution is `https://www.boe.es/eli/es/c/1978/12/27/(1)`, and its consolidated text is `https://www.boe.es/eli/es/c/1978/12/27/(1)/con`.
  - A permanent dated link to one wording is the ELI address of its consolidated version, with the date.
- **The agency's open data:** `https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/<reference>` gives a norm's consolidated text as data. Each Spanish snapshot in the text mirror names it as its `url`, and names in `gazette` the item of the BOE that published its wording.

## What the consolidated collection holds

- It holds «las principales normas del ordenamiento jurídico», of the State and of the autonomous communities: more than 10,000, by the agency's page on ELI. It does not hold every norm the BOE has published.
- It brings in only express changes, corrections and repeals, «de carácter expreso». Tacit ones are not recorded, and neither is anything that needs a subjective interpretation.
- Corrections of errors and misprints are merged into the original text, and do not count as changes.
- For a norm of an autonomous community, it records only the changes made by norms with the rank of law.
- A new version usually follows the publication of the change that makes it by 1 to 3 working days.
- It has no legal value: «Para fines jurídicos, debe consultarse la publicación oficial». So every Spanish snapshot in the text mirror says `authentic: false`.

## Languages

- `es`: authentic.

Castilian is the official Spanish language of the State, and the other Spanish languages are also official in their autonomous communities, under their statutes. This is article 3 of the Constitution, `boe-a-1978-31229/articulo-3`.

Real Decreto 489/1997, de 14 de abril (`BOE-A-1997-8204`), sets how laws are published in those languages:

- Laws, royal decree-laws and legislative royal decrees are published in Castilian in the BOE, and that publication gives them full effect (article 1.1).
- They may also be published in the other official languages, where the competent bodies of the autonomous community so decide (article 1.2).
- Those publications may be made in the BOE or in the community's own gazette (article 2.2). The BOE publishes them as supplements, in Catalan, Galician, Valencian and Basque.

Neither the decree nor the BOE's pages on the supplements say that the texts in the other languages are authentic. So `jurisdiction.toml` records Castilian alone, and the cells cite the Castilian text, which is the text the mirror's Spanish snapshots hold.

## How texts are cut

A norm is named by four things: its rank, its number and year, the day it was signed, and its title. An example is «Real Decreto 489/1997, de 14 de abril, sobre publicación de las Leyes en las lenguas cooficiales de las Comunidades Autónomas». The BOE also gives each item a reference, such as `BOE-A-1997-8204`.

A text cites a numbered paragraph of an article after a full stop. For example, the same decree cites «el artículo 2.1 del Código Civil», which is paragraph 1 of article 2.

A provision in the text mirror is a whole article, an additional, transitional, repealing or final provision, or an annex. The preamble, the signatures and the headings of titles and chapters are not provisions.

A provision's id is the norm's reference in lower case, a slash and the provision, such as `boe-a-1978-31229/articulo-14` or `boe-a-1978-31229/disposicion-transitoria-novena`. The text mirror's contract gives the whole rule, with articles such as `5 bis` and with annexes, in [Provision ids from Spain's gazette](https://github.com/lefttocodify/open-world-texts/blob/main/schemas/README.md#provision-ids-from-spains-gazette). A cell cites the article's snapshot and quotes the words of the paragraph it rests on.

Each snapshot is one wording of a provision. It names in `gazette` the item of the BOE that published that wording. The text mirror dates it by the day the wording came into force, which is the `fecha_vigencia` of the agency's open data, not by the day it was published. For example, article 13 of the Constitution has two snapshots: its wording of 29 December 1978, and that of 28 August 1992, from the reform `BOE-A-1992-20403`.

## Calendar

`jurisdiction.toml` records the calendar `gregory`, and the texts are dated in the Gregorian calendar.

A norm has three dates:

- the day it was signed, which is in its title and in its ELI address;
- the day the BOE published it («Publicado en»);
- the day it came into force («Entrada en vigor»).

A law comes into force twenty days after its complete publication in the BOE, unless it says otherwise. This is article 2.1 of the Código Civil, `BOE-A-1889-4763`. The Constitution came into force on the day it was published, and so did its reform of 1992.

A cell's version starts on the day its wording came into force, which is the day its snapshot is dated by. Days are written in four ways:

- the BOE's pages write a day as `dd/mm/yyyy`;
- its version links write it as `yyyymmdd`;
- its ELI addresses give the day a norm was signed as `yyyy/mm/dd`, and a version's day as `yyyymmdd`;
- the text mirror writes it as `yyyy-mm-dd`.

## Licence

The texts are open, under `es-boe-2024`: the agency's «Condiciones de reutilización». This is the standard licence that the agency approved by its resolution of 27 June 2024, and it applies from 28 June 2024. It says: «Las presentes condiciones permiten la reutilización de los documentos sometidos a ellas» … «para fines comerciales y no comerciales».

Its conditions are:

- to cite the source, «Fuente de los datos: Agencia Estatal Boletín Oficial del Estado»;
- not to change the meaning of the information;
- to give the date of the document's last update, where the document gives one;
- not to suggest that the information is official;
- for a consolidated text, to say that it is «un texto consolidado de carácter meramente informativo».

The conditions do not cover the works of the agency's Biblioteca Jurídica Digital, which are under CC BY-NC-ND 4.0 unless a work says otherwise. Nor do they cover the site's domains, design and graphics.

## Instruments the cells rely on

| Instrument | Id in the mirror | Rank | In force |
| --- | --- | --- | --- |
| Constitución Española | `boe-a-1978-31229` | constitution | 29 December 1978 |

The Constitution is the first of Spain's norms in the text mirror, from open-world-texts#14. The mirror also holds its later wordings: article 13 from 28 August 1992, article 135 from 27 September 2011, article 49 from 17 February 2024 and article 69 from 20 May 2026. The other norms of the launch topics follow, and each is added here once it is in the mirror.

## Not found on the publisher's pages

- What the letter after `BOE-` in a reference stands for.
- The day from which the consolidated collection holds a norm's versions.
- Whether a text in one of the other official languages has any legal value of its own. The BOE's help page for the Catalan supplement calls it a translation of the laws, and neither that page nor the decree says what value the translation has.
- The definitions of the dates in the agency's open data. Its document on the interface could not be read here, so the meaning of `fecha_vigencia` rests on the text mirror's importer, which was written from that document.
