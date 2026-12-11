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

The table lists every Spanish norm that the text mirror holds, by the day each came into force. The rank is the class that the mirror gives each norm from the rank the agency records for it, by the table in [the mirror's importer](https://github.com/lefttocodify/open-world-texts/blob/main/tools/importer/README.md#the-norm-entry). The day in force is the agency's `fecha_vigencia`, as the mirror records it.

| Instrument | Id in the mirror | Rank | In force |
| --- | --- | --- | --- |
| Real Decreto de 24 de julio de 1889 por el que se publica el Código Civil | `boe-a-1889-4763` | regulation | 16 August 1889 |
| Constitución Española | `boe-a-1978-31229` | constitution | 29 December 1978 |
| Ley Orgánica 2/1979, de 3 de octubre, del Tribunal Constitucional | `boe-a-1979-23709` | statute | 25 October 1979 |
| Ley Orgánica 2/1980, de 18 de enero, sobre regulación de las distintas modalidades de referéndum | `boe-a-1980-1564` | statute | 24 January 1980 |
| Ley Orgánica 7/1980, de 5 de julio, de Libertad Religiosa | `boe-a-1980-15955` | statute | 13 August 1980 |
| Ley Orgánica 3/1981, de 6 de abril, del Defensor del Pueblo | `boe-a-1981-10325` | statute | 27 May 1981 |
| Ley Orgánica 4/1981, de 1 de junio, de los estados de alarma, excepción y sitio | `boe-a-1981-12774` | statute | 6 June 1981 |
| Ley 50/1981, de 30 de diciembre, por la que se regula el Estatuto Orgánico del Ministerio Fiscal | `boe-a-1982-837` | statute | 2 February 1982 |
| Resolución de 24 de febrero de 1982 por la que se ordena la publicación en el «Boletín Oficial del Estado» del nuevo Reglamento del Congreso de los Diputados | `boe-a-1982-5196` | regulation | 24 February 1982 |
| Ley Orgánica 2/1982, de 12 de mayo, del Tribunal de Cuentas | `boe-a-1982-11584` | statute | 10 June 1982 |
| Ley Orgánica 3/1984, de 26 de marzo, reguladora de la iniciativa legislativa popular | `boe-a-1984-7249` | statute | 16 April 1984 |
| Ley Orgánica 5/1985, de 19 de junio, del Régimen Electoral General | `boe-a-1985-11672` | statute | 21 June 1985 |
| Ley Orgánica 6/1985, de 1 de julio, del Poder Judicial | `boe-a-1985-12666` | statute | 3 July 1985 |
| Ley 7/1988, de 5 de abril, de Funcionamiento del Tribunal de Cuentas | `boe-a-1988-8678` | statute | 27 April 1988 |
| Ley 37/1992, de 28 de diciembre, del Impuesto sobre el Valor Añadido | `boe-a-1992-28740` | statute | 1 January 1993 |
| Texto refundido del Reglamento del Senado aprobado por la Mesa del Senado, oída la Junta de Portavoces, en su reunión del día 3 de mayo de 1994 | `boe-a-1994-10830` | regulation | 10 May 1994 |
| Ley Orgánica 10/1995, de 23 de noviembre, del Código Penal | `boe-a-1995-25444` | statute | 24 May 1996 |
| Ley 50/1997, de 27 de noviembre, del Gobierno | `boe-a-1997-25336` | statute | 18 December 1997 |
| Ley Orgánica 5/2000, de 12 de enero, reguladora de la responsabilidad penal de los menores | `boe-a-2000-641` | statute | 13 January 2001 |
| Ley Orgánica 6/2002, de 27 de junio, de Partidos Políticos | `boe-a-2002-12756` | statute | 29 June 2002 |
| Ley Orgánica 5/2005, de 17 de noviembre, de la Defensa Nacional | `boe-a-2005-18933` | statute | 8 December 2005 |
| Ley 39/2007, de 19 de noviembre, de la carrera militar | `boe-a-2007-19880` | statute | 1 January 2008 |
| Ley 14/2013, de 27 de septiembre, de apoyo a los emprendedores y su internacionalización | `boe-a-2013-10074` | statute | 29 September 2013 |
| Ley 27/2014, de 27 de noviembre, del Impuesto sobre Sociedades | `boe-a-2014-12328` | statute | 1 January 2015 |
| Ley 3/2015, de 30 de marzo, reguladora del ejercicio del alto cargo de la Administración General del Estado | `boe-a-2015-3444` | statute | 20 April 2015 |
| Real Decreto Legislativo 2/2015, de 23 de octubre, por el que se aprueba el texto refundido de la Ley del Estatuto de los Trabajadores | `boe-a-2015-11430` | statute | 13 November 2015 |
| Real Decreto Legislativo 8/2015, de 30 de octubre, por el que se aprueba el texto refundido de la Ley General de la Seguridad Social | `boe-a-2015-11724` | statute | 2 January 2016 |
| Real Decreto 126/2026, de 18 de febrero, por el que se fija el salario mínimo interprofesional para 2026 | `boe-a-2026-3815` | regulation | 20 February 2026 |
| Real Decreto 1013/2026, de 18 de noviembre, por el que se fija el salario mínimo interprofesional para 2027 | `boe-a-2026-24189` | regulation | 1 January 2027 |

The rank is the class of the act under which the agency records each text, as the titles show, and not a judgment of the text's force. The agency records the Civil Code under the royal decree of 1889 that published it, the Congress's Standing Orders under the resolution of 1982 that ordered their publication in the BOE, and the Senate's under the consolidated text that its Bureau approved in 1994. The Standing Orders are the chambers' own rules: article 72.1 of the Constitution says «Las Cámaras establecen sus propios Reglamentos», and article 27.2 of the Organic Law of the Constitutional Court lists among the texts that may be declared unconstitutional «d) Los Reglamentos de las Cámaras y de las Cortes Generales.»

The Constitution came into the text mirror first, in open-world-texts#14, with its later wordings: article 13 from 28 August 1992, article 135 from 27 September 2011, article 49 from 17 February 2024 and article 69 from 20 May 2026. The Organic Law on religious freedom followed in open-world-texts#16, twenty-four norms for the launch topics in open-world-texts#23, the General Social Security Act in open-world-texts#24, the Senate's Standing Orders in open-world-texts#25 and the law on the functioning of the Tribunal de Cuentas in open-world-texts#26. A norm that reaches the mirror later gets a row here.

Each chamber's Standing Orders tie their coming into force to their publication in the «Boletín Oficial de las Cortes Generales», not in the BOE, and the day in force that the mirror records for each is earlier than the day the BOE published it: 24 February 1982 against 5 March 1982 for the Congress, and 10 May 1994 against 13 May 1994 for the Senate. The Congress's first final provision says: «El presente Reglamento entrará en vigor el día de su publicación en el "Boletín Oficial de las Cortes Generales". También se publicará en el "Boletín Oficial del Estado".» The Senate's final provision says that its consolidated text «entrará en vigor el día siguiente al de su publicación en el «Boletín Oficial de las Cortes Generales», Senado».

Real Decreto 1013/2026 comes into force on 1 January 2027. The mirror's entry for it, fetched on 11 December 2026, marks it as not yet in force.

## Not found on the publisher's pages

- What the letter after `BOE-` in a reference stands for.
- The day from which the consolidated collection holds a norm's versions.
- Whether a text in one of the other official languages has any legal value of its own. The BOE's help page for the Catalan supplement calls it a translation of the laws, and neither that page nor the decree says what value the translation has.
- The definitions of the dates in the agency's open data. Its document on the interface could not be read here, so the meaning of `fecha_vigencia` rests on the text mirror's importer, which was written from that document.
