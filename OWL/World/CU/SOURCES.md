# Cuba source guide

The Ministerio de Justicia publishes Cuba’s written law in the *Gaceta Oficial de la República de Cuba*. The Gazette issue is the authoritative source for the text as published. The Asamblea Nacional del Poder Popular posts copies of selected issues and lists bills separately on its legislative work page. [National Assembly’s Gazette page](https://www.parlamentocubano.gob.cu/gaceta-oficial-de-la-republica-de-cuba), [Legislative work](https://www.parlamentocubano.gob.cu/labor-legislativa)

## Publishers

The proposed official publisher for `CU` is the Ministerio de Justicia, Gaceta Oficial de la República de Cuba, at `www.gacetaoficial.gob.cu`. The Gazette index links to issue pages such as `/es/gaceta-oficial-no-97-extraordinaria-de-2026` and to PDFs under `/sites/default/files/`. The PDFs checked use names such as `goc-2022-o122.pdf`, `goc-2019-ex5_0.pdf` and `goc-2026-es1.pdf`. Copy the download address from the index or issue page, including any suffix in the filename. [Archived Gazette index](https://web.archive.org/web/20261114081941/https://www.gacetaoficial.gob.cu/es), [Ordinary issue PDF capture](https://web.archive.org/web/20250710164712/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2022-o122.pdf), [Extraordinary issue PDF capture](https://web.archive.org/web/20261015001003/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2019-ex5_0.pdf), [Special issue PDF capture](https://web.archive.org/web/20260115215737/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2026-es1.pdf)

For a dated reference, keep the issue’s PDF address with the edition, number, publication date and printed page from the PDF. A dated archive capture also preserves the copy read. The National Assembly’s copies are served from `www.parlamentocubano.gob.cu/sites/default/files/documento/` under year and month directories. Use the masthead for the Gazette date when the Assembly’s upload path gives a different month. [Special issue on the Assembly site](https://www.parlamentocubano.gob.cu/sites/default/files/documento/2026-01/goc-2025-es9_0.pdf)

The Gazette’s help distinguishes issues that publish instruments as made, concorded wordings published under a legislative mandate, and concordances prepared by the Gazette’s editors and offered on the site. The latter help locate amendments in the issues that published them. The special issue for the tax code is an example of a published concordance and names the instruments it incorporates. [Archived Gazette help](https://web.archive.org/web/20260728173022/https://www.gacetaoficial.gob.cu/es/ayuda), [Special issue PDF capture](https://web.archive.org/web/20260115215737/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2026-es1.pdf)

## Languages

The official issues checked publish the authentic wording in Spanish (`es`). The proposed language for snapshots and cell citations is Spanish. [National Assembly’s legislative work](https://www.parlamentocubano.gob.cu/labor-legislativa)

## How texts are cut

Record the kind of instrument, its number and year where given, the issuing body, the article or named provision, and the Gazette issue locator. The Gazette’s help says instruments published from 2016 receive a registration number of the form `GOC-<publication-year>-<registration-number>-<edition-code><issue-number>`. The help lists `O` for *Ordinaria*, `EX` for *Extraordinaria*, `EXE` for *Extraordinaria Especial*, `ES` for *Especial* and `OS` for *Ordinaria Especial*. An instrument’s year can differ from the year in its Gazette registration. [Archived Gazette help](https://web.archive.org/web/20260728173022/https://www.gacetaoficial.gob.cu/es/ayuda), [Ordinary issue on the Assembly site](https://www.parlamentocubano.gob.cu/sites/default/files/documento/2026-05/goc-2026-o39.pdf)

For the first imports, the proposed norm id is the original publication’s registration number in lowercase. Keep that id when an amendment or a later concordance supplies another wording. Cut one snapshot per article or individually headed provision. For example, the proposed id for article 2 of the Constitution is `goc-2019-406-ex5/articulo-2`. For a named final provision, use a level such as `disposicion-final-segunda`. A citation of a paragraph uses its whole article’s snapshot. For older instruments without a registration number, use the issuing body and the original issue to establish a unique norm id at import. [Original Constitution issue PDF capture](https://web.archive.org/web/20261015001003/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2019-ex5_0.pdf), [Pinned mirror’s provision id rules](https://github.com/lefttocodify/open-world-texts/blob/f665a6c622195b8004d32f5308852364cf92b4b4/schemas/README.md#where-files-live)

## Calendar

The Gazette dates its issues in the Gregorian calendar (`gregory`), often spelling out the month on the masthead and using day, month and year in the page header. The masthead dates publication. Look for the date in force in the wording’s commencement provision, often among the final provisions. It can give a day or count from publication. Use the amending instrument’s commencement provision for the wording it changes. A consolidated issue’s masthead dates that edition. The mirror records the date the wording came into force where the publisher gives it, with the first retrieval date as the fallback under its contract. [Special issue PDF capture](https://web.archive.org/web/20260115215737/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2026-es1.pdf), [Pinned mirror’s dating rule](https://github.com/lefttocodify/open-world-texts/blob/f665a6c622195b8004d32f5308852364cf92b4b4/schemas/README.md#where-files-live)

## Licence

The official legal wording is open for reuse. Cuba’s copyright act excludes official legislative, administrative and judicial texts and their official translations from its protection. [Gazette copyright issue O122](https://web.archive.org/web/20250710164712/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2022-o122.pdf)

The archived Gazette site displays a DESOFT rights notice in its footer. Reuse of website content and editorial additions, such as annotations in concorded editions, needs a separate review. [Archived Gazette site](https://web.archive.org/web/20261114081941/https://www.gacetaoficial.gob.cu/es)

The pinned mirror accepts `cc-by-4.0` and `es-boe-2024`. A text-mirror maintainer needs to register an applicable licence id for this reuse basis before the Gazette can be recorded as a publisher and its texts imported. [Pinned licences](https://github.com/lefttocodify/open-world-texts/blob/f665a6c622195b8004d32f5308852364cf92b4b4/tools/licences.toml)

## Instruments the cells rely on

The pinned mirror holds zero Cuban snapshots. The issue references above document the publisher’s formats for future imports. [Pinned manifest](https://github.com/lefttocodify/open-world-texts/blob/f665a6c622195b8004d32f5308852364cf92b4b4/manifest.json)

## What could not be checked

The live Gazette host returned HTTP 403 on the homepage and the sampled PDF. The link patterns above come from captures of the Gazette’s own pages and files and the Assembly’s official copies. A Gazette permalink policy, the completeness of the online archive, and the legal status of the electronic edition relative to the print edition still need verification. The status of any concordance proposed for import needs to be checked against the notice and the relevant official issues.
