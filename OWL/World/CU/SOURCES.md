# Cuba source guide

The Ministerio de Justicia publishes Cuba’s written law in the *Gaceta Oficial de la República de Cuba*. The Gazette issue is the authoritative source for the text as published. The Asamblea Nacional del Poder Popular posts copies of selected issues and lists bills separately on its legislative work page. [National Assembly’s Gazette page](https://www.parlamentocubano.gob.cu/gaceta-oficial-de-la-republica-de-cuba), [Legislative work](https://www.parlamentocubano.gob.cu/labor-legislativa)

## Publishers

The official publisher recorded for `CU` is the Ministerio de Justicia, Gaceta Oficial de la República de Cuba, at `www.gacetaoficial.gob.cu`. The Gazette index links to issue pages such as `/es/gaceta-oficial-no-97-extraordinaria-de-2026` and to PDFs under `/sites/default/files/`. The PDFs checked use names such as `goc-2022-o122.pdf`, `goc-2019-ex5_0.pdf` and `goc-2026-es1.pdf`. Copy the download address from the index or issue page, including any suffix in the filename. [Archived Gazette index](https://web.archive.org/web/20261114081941/https://www.gacetaoficial.gob.cu/es), [Ordinary issue PDF capture](https://web.archive.org/web/20250710164712/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2022-o122.pdf), [Extraordinary issue PDF capture](https://web.archive.org/web/20261015001003/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2019-ex5_0.pdf), [Special issue PDF capture](https://web.archive.org/web/20260115215737/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2026-es1.pdf)

For a dated reference, keep the issue’s PDF address with the edition, number, publication date and printed page from the PDF. A dated archive capture also preserves the copy read. The National Assembly’s copies are served from `www.parlamentocubano.gob.cu/sites/default/files/documento/` under year and month directories. Use the masthead for the Gazette date when the Assembly’s upload path gives a different month. [Special issue on the Assembly site](https://www.parlamentocubano.gob.cu/sites/default/files/documento/2026-01/goc-2025-es9_0.pdf)

The Gazette’s help distinguishes issues that publish instruments as made, concorded wordings published under a legislative mandate, and concordances prepared by the Gazette’s editors and offered on the site. The latter help locate amendments in the issues that published them. The special issue for the tax code is an example of a published concordance and names the instruments it incorporates. [Archived Gazette help](https://web.archive.org/web/20260728173022/https://www.gacetaoficial.gob.cu/es/ayuda), [Special issue PDF capture](https://web.archive.org/web/20260115215737/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2026-es1.pdf)

Five secondary publishers are recorded for `CU`: elTOQUE, Legalis; the Asamblea Nacional del Poder Popular, for seven pages only; the libraries of the University of Florida, for one decree and for the first wording of the Constitution of 1976 only; FAOLEX, the legal database of the FAO, for one file only; and Directorio Cubano, for three files only. The first is elTOQUE, Legalis, at `legaliscuba.org` and `api-gaceta.eltoque.com`. elTOQUE launched Legalis, a site that gives access to Cuban law, in March 2023. elTOQUE is an independent outlet, not part of the Cuban state, and its pages say that it is a project of Mas Voces Foundation. Its article of 21 March 2023 that launched Legalis says that a team of programmers, jurists and information scientists made it, and names Eloy Viera Cañive, of elTOQUE Jurídico, as its coordinator and Julio Antonio Fernández Estrada, a doctor in legal sciences, as the author of its glossary. It says too that a team of jurists made more than 52,000 labels from a review of the Gazette’s issues and norms. IPS Cuba gave the same account of the team, the coordinator and the labels on 31 March 2023. [Archived launch article](https://web.archive.org/web/20250317233819/https://eltoque.com/es/legalis-nueva-plataforma-para-entender-las-leyes-cubanas), [IPS Cuba’s article](https://www.ipscuba.net/espacios/como-acceder-a-las-leyes-cubanas-desde-plataformas-digitales/)

Legalis took its files from the Gazette’s site. elTOQUE’s account of how it was built says that the Gazette’s PDFs from before 2009 were scanned images, whose text its team read with optical character recognition, and that its legal practitioners’ manual review gave each norm labels for its search. The account describes no proofreading of the text. [Archived account of how Legalis was built](https://web.archive.org/web/20251113114745/https://eltoque.com/democratizar-el-acceso-a-las-normas-juridicas-cubanas)

In 37 issues from 2016 to 2026 that web archives hold from both sites, compared in December 2026, Legalis’s PDF was the Gazette’s own file, byte for byte: each pair has the same SHA-256. This shows nothing of the issues not compared. Both copies of `goc-2016-ex11.pdf`, for example, have the SHA-256 `d8f285b0786e5517e178168bc61570a17cfcca0e189762ebd497d89ae777bcfb`. The Wayback Machine holds Legalis’s files as its server sent them, and 36 of the 37 compared came compressed with gzip, so the digest in the archive’s index is not the PDF’s, and the bytes held do not open as a PDF until they are unpacked. Unpacked, they were the Gazette’s file, so a copy is unpacked before it is hashed. [Legalis’s copy, archived](https://web.archive.org/web/20250110023733/https://api-gaceta.eltoque.com/files/goc-2016-ex11.pdf), [The Gazette’s file, archived](https://web.archive.org/web/20220719003650/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2016-ex11.pdf)

A norm’s page on Legalis is `https://legaliscuba.org/normativa/<slug>`, such as `/normativa/constitucion-de-la-republica-de-cuba`, and some pages have the norm’s id in Legalis’s data in place of the slug. The list of issues is `https://legaliscuba.org/gacetas`. A script draws these pages, so an archive’s capture of one holds no law text. The PDF of an issue is `https://api-gaceta.eltoque.com/files/<issue>.pdf`, under the Gazette’s own file name, sometimes without its `_0` suffix: Legalis’s `goc-2021-ex14.pdf` is the Gazette’s `goc-2021-ex14_0.pdf`. The project’s owner reports that on 24 December 2026 the list went back only to 1990, so the issues of 1976, 1985 and 1987 that were looked for are not in it. Legalis’s earlier address, `legalis.eltoque.com`, redirects to `legaliscuba.org`. [Archived page of the Constitution on Legalis](https://web.archive.org/web/20251216083547/https://legaliscuba.org/normativa/constitucion-de-la-republica-de-cuba), [Archived list of issues](https://web.archive.org/web/20260515013550/https://legaliscuba.org/gacetas), [Archived redirect from the earlier address](https://web.archive.org/web/20260825132946/https://legalis.eltoque.com/)

A text is taken from the Gazette’s own file wherever that file can be had, live or in an archive’s capture. Legalis’s copy is only for an issue whose official file cannot be had either way, and the pull request that imports it says where the official file was looked for. Where Legalis’s copy has the same SHA-256 as a capture of the Gazette’s file, the text is imported from the Gazette’s address, as `official`. Only the PDF of the issue is taken from Legalis: never the text its pages show, nor its summaries, labels, status or glossary. That text is taken from whole pages of the issue, so a norm’s text can open with the masthead or with the end of the norm before it. Legalis’s text of Resolución 41/2023 of the Ministerio de Finanzas y Precios, `GOC-2023-271-EX20`, opens with the end of Resolución 39/2023, which comes before it on printed page 109 of the Gaceta Oficial No. 20 Extraordinaria of 31 March 2023. [Archived list of norms from Legalis’s data](https://web.archive.org/web/20250812001222/https://api-gaceta.eltoque.com/api/normativas/?year_gte=2009&ordering=-read_count), [The Gazette’s issue, archived](https://web.archive.org/web/20250718021721/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2023-ex20.pdf)

A text taken from Legalis’s copy is marked `tier: secondary`, `authentic: false` and `verification: manual`. Its `url` is the PDF’s address on `api-gaceta.eltoque.com`, its `publisher` is `elTOQUE, Legalis`, the name in `jurisdiction.toml`, and its `gazette` is the Gazette’s own address for the issue, so that a reader can go from the copy to the original. A snapshot never changes, so a version imported as `secondary` stays `secondary`. [Mirror’s front matter](https://github.com/lefttocodify/open-world-texts/blob/73bd99dad123dbd89fe7a1c2d86afb477cf11186/schemas/README.md#front-matter)

Legalis searches the text of the norms as well as its own labels, while the Gazette’s own search, as elTOQUE described it in 2023, reads only the details recorded about a norm, not its text. So Legalis can help to find a norm, and a cell’s search record may name `legaliscuba.org`. The status that Legalis gives a norm, such as «Activa», «Vigente», «Modificada» or «Derogada», is its own, and is never the basis for saying that a norm is in force or repealed. [Archived launch article](https://web.archive.org/web/20250317233819/https://eltoque.com/es/legalis-nueva-plataforma-para-entender-las-leyes-cubanas), [Archived account of how Legalis was built](https://web.archive.org/web/20251113114745/https://eltoque.com/democratizar-el-acceso-a-las-normas-juridicas-cubanas), [Archived count of Legalis’s status labels, June 2023](https://web.archive.org/web/20230623154257/https://api-gaceta.eltoque.com/api/normativas/estados)

The second is the Asamblea Nacional del Poder Popular, at `www.parlamentocubano.gob.cu`. It made the law, but the Gazette publishes it, so the Assembly’s own copy of a law’s text counts as secondary. **Only seven pages of its site are open as sources of text: its page of Ley 59/1987, the Código Civil; its page of Ley 54/1985, the Ley de Asociaciones; its page of Ley 21/1979, the Código Penal that came before Ley 62; its page of Ley 51/1985, the Ley del Registro del Estado Civil; its page of Ley 37/1982, the Ley Electoral that came before Ley 72; its page of Ley 55/1986, which changes Ley 37; and its page of Ley 4/1977, the Ley de Organización del Sistema Judicial**, and of each page only the text of the law, with none of the page’s notes, labels or menus. Each is read in one capture of the Wayback Machine: the first two, which no longer open on the Assembly’s site, in captures of 10 April 2019, the third in one of 1 November 2018, the fourth in one of 10 April 2019, the fifth in one of 11 December 2018, the sixth in one of 10 April 2019, and the seventh in one of 9 March 2019.

The page of the Código Civil is a file with the SHA-256 `93dc7ef794417ad622f4547f9950dafcaa4f6cc3e4bff36bb3f33cac13451346`. It is open because the Gazette’s issue that first published the code, No. 9 Extraordinaria of 15 October 1987, was not found, live or in an archive. The page does not name that issue. The Gazette’s own record of the law, which a text from the page links as its `gazette`, names no issue either and links no file, so it is not the issue of 1987. It is also not a full list of the law’s changes: as captured on 16 August 2026 it lists nine norms, and at least Decretos-Leyes 125/1991, 140/1993 and 358/2018 changed the code too. Compared by script with the Gazette’s updated text of 2022, it has other words in each article that the updated text marks as changed, so it holds the code as it was first made. [Archived page of the Código Civil](https://web.archive.org/web/20190410115341/http://www.parlamentocubano.gob.cu/index.php/documento/codigo-civil/), [Gazette’s record of Ley 59, archived](https://web.archive.org/web/20260816064445/https://www.gacetaoficial.gob.cu/es/ley-59-de-1987-de-asamblea-nacional-del-poder-popular)

The page of the Ley de Asociaciones is a file with the SHA-256 `80bbaa5c66788bc891f7e3eca0ed14eab5be43796e757462e61193e100543cb8`. It is open because no file, issue page or record of the law was found at the Gazette, live or in an archive. Legalis was not searched for it, because its site answered with the error 403. The Gazette’s own index of the second half of 1985 names the law and the issue that first published it, No. 19 Extraordinaria of 27 December 1985, page 119, and a text from the page links that index as its `gazette`. An index is not the issue, and it holds no text of the law. With no record of the law at the Gazette, there is no official list of its later changes, so a cell that relies on it says what was searched for them. [Archived page of the Ley de Asociaciones](https://web.archive.org/web/20190410115643/http://www.parlamentocubano.gob.cu/index.php/documento/ley-de-asociaciones/), [Gazette’s index of the second half of 1985, archived, printed page 31](https://web.archive.org/web/20220212043702/https://www.gacetaoficial.gob.cu/sites/default/files/indice_referativo_1985_2do_semestre.pdf)

The regulation of the Ley de Asociaciones is Resolución 53/1986 of the Ministerio de Justicia, of 14 July 1986, first published in Gazette No. 56 Ordinaria of 23 July 1986, page 915. No copy fit to import was found: the one found was typed in 2006 and is on a site that publishes no laws. [Gazette’s index of the second half of 1986, archived, printed page 24](https://web.archive.org/web/20220212043753/https://www.gacetaoficial.gob.cu/sites/default/files/indice_referativo_2_do_semestre_1986.pdf)

The page of Ley 21/1979, headed «Código Penal», is a file with the SHA-256 `6359d45a0b7956581a7e6317ed63db17a6e9da9ef2da64cc97443a6958ba1343`. It prints «Ley No. 21», passed in the Assembly’s session of 28 to 30 December 1978. It is not Ley 62/1987, which replaced it, though the page’s heading does not say so. It is open because the issue that first published the law was not found. The Ministry of Justice’s edition of 1979 gives on its title page the law’s date, 15 February 1979, and the day of that issue, 1 March 1979. A scan of that edition is used to check the page, and not as a source. The issue’s masthead was seen in a facsimile of its first page, torn, in a book of the same ministry of 1985: «EDICION ORDINARIA», «Número 3», «Página 47». The Gazette’s site has no address of the issue, no record of the law and no index of 1979, so the `gazette` of these texts is empty. [Archived page of Ley 21](https://web.archive.org/web/20181101232256/http://www.parlamentocubano.gob.cu:80/index.php/documento/codigo-penal/), [Title page of the edition of 1979](https://ufdcimages.uflib.ufl.edu/AA/00/06/88/12/00001/00002.jpg), [Facsimile of the issue’s first page](https://ufdcimages.uflib.ufl.edu/AA/00/06/49/18/00001/00030.jpg)

**The page of Ley 21 has lost or changed words, and a cell must not rest on the words at these places.** The mirror keeps the page’s text as it stands. The import’s description gives, for each place, what the page says and what the edition of 1979 has. [Import of Ley 21](https://github.com/lefttocodify/open-world-texts/pull/234)

- **Words lost or replaced:** articles 4.1, 22.2, 64.1, 70.7 d), 122 ch), 159.2, 385.2 c), 397 and 398.
- **Words that change the sense:** articles 43.2, 56.1 b), 64.4, 98.2, 101.1, 110, 142.1, 204.3, 205 c), 228.2, 230, 255, 266.1, 269 d), 316 d) and 331.1.

The page has smaller slips in many other articles. A cell that quotes any article of Ley 21 should compare the words with the edition of 1979. Its print is faint in places, above all in articles 34, 58, 186, 236, 315, 316 and 340, so a difference there could have been missed.

The page of Ley 51/1985, headed «Ley del Registro del Estado Civil», is a file with the SHA-256 `6a321dc108194780d3011453eb2aebef9268a3792103e208c33af72ea4f23a55`. It is open because the issue that first published the law was not found. The Gazette’s index of the second half of 1985 names that issue, No. 50 Ordinaria of 22 August 1985, page 843; its masthead was not seen. The Gazette’s record of the law, which a text from the page links as its `gazette`, names no issue and links no file. Of the changes to the law it names only Leyes 156/2022 and 175/2024. The one other copy found was itself taken from the Assembly’s site, so nothing outside that site confirms the text of 1985, except where Ley 156 prints an article’s unchanged parts again. [Archived page of Ley 51](https://web.archive.org/web/20190410130900/http://www.parlamentocubano.gob.cu/index.php/documento/ley-del-registro-del-estado-civil/), [Gazette’s record of Ley 51, archived](https://web.archive.org/web/20250713211655/https://www.gacetaoficial.gob.cu/es/ley-51-de-1985-de-asamblea-nacional-del-poder-popular), [Import of Ley 51](https://github.com/lefttocodify/open-world-texts/pull/256)

**The page of Ley 51 has lost or garbled words in articles 43, 49 and 61, and no cell must rest on these three alone.** The mirror keeps the page’s text as it stands:

- **Article 43** «se podrá excepcionalmente una vez»: the verb is missing.
- **Article 49** «mediante el documento público» and «Si el padre impugnara en término de paternidad».
- **Article 61**, before its last paragraph, «a que se refiere el Código de Familia en dicho Código»: words are missing after «Familia». This is the wording until 26 September 2022. The one after it comes from Ley 156.

The page has smaller slips, of letters and small words, in some twenty other places, which the import’s description lists.

The page of Ley 37/1982, headed «Ley Electoral», is a file with the SHA-256 `a01b39b10b56dbcc0f104e6eec6dc3a11bfd78d80c79a05fa73399844b485dbb`, and that of Ley 55/1986, which gives articles 47 and 107 of Ley 37 new wordings, one with the SHA-256 `242ed0ca4ed49364213d0cba525cf17e9564eea0f8409b8339aa111505d9ee00`. They are open because the issues that first published the two laws were not found. Two official texts settle the first issue, No. 42 Extraordinaria of 18 September 1982: the *Boletín del Tribunal Supremo Popular* of 1982 names its number, and the fourth transitional provision of Ley 72/1992 its day. An index of the Unión Nacional de Juristas prints the 16th, which is the reading not taken. The Gazette’s index of 1986 names the issue of Ley 55, special issue No. 5 of 7 July 1986, page 9. Neither masthead was seen. No record of either law was found on the Gazette’s site, so the `gazette` of these texts is empty. Nothing outside the Assembly’s site confirms the text of 1982. [Archived page of Ley 37](https://web.archive.org/web/20181211111023/http://www.parlamentocubano.gob.cu/index.php/documento/ley-electoral/), [Archived page of Ley 55](https://web.archive.org/web/20190410115543/http://www.parlamentocubano.gob.cu/index.php/documento/ley-de-modificacion-la-ley-electoral/), [Import of Ley 37](https://github.com/lefttocodify/open-world-texts/pull/260)

**The page of Ley 37 has lost or garbled words in articles 3 ch), 70 a), 96, 100, 171 and 189, and no cell must rest on these places alone.** The mirror keeps the page’s text as it stands:

- **Article 3 ch)**, on who can be elected a deputy, says «delegados» where deputies are expected.
- **Article 70 a)** «para Secretario de la asamblea les concede la palabra»: words are missing after «asamblea».
- **Article 96** «y entregarles sus correspondientes a su demarcación por las Comisiones Electorales Municipales, éstas proceden»: a line is printed twice.
- **Article 100** «La Comisión Electoral Nacional Municipal, en su caso»: two commissions run together.
- **Article 171** «candidatos a delegados a la Asamblea Nacional», in the section on the municipal assembly.
- **Article 189** has lost the layout of the ballot.

The page also prints the number 162 twice. The first of the two is article 161 again, and is left out. The second is held as article 162. The import’s description lists the smaller slips.

The page of Ley 4/1977, headed «Ley de Organización del Sistema Judicial», is a file with the SHA-256 `f9e97db35caef51fc265a9f39d90ebc0d8a2a2975e60a8a15651e06d680d8410`. It is open because the issue that first published the law, No. 31 of 12 August 1977, was not found. A corrected copy came out in No. 36 of 25 August 1977, which was not found either, and **it is not known whether the page has the text as corrected**. The Gazette’s record of the law, which a text from the page links as its `gazette`, names no change to it and only Ley 83/1997 as repealing it. A print of the law by the Assembly itself, of 1977, is in the library of the University of Florida. It was used to check the page and is not a source, and it does not say either whether it has the corrections. [Archived page of Ley 4](https://web.archive.org/web/20190309053550/http://www.parlamentocubano.gob.cu/index.php/documento/ley-de-organizacion-del-sistema-judicial/), [Gazette’s record of Ley 4, archived](https://web.archive.org/web/20260422025415/https://www.gacetaoficial.gob.cu/es/ley-4-de-1977-de-asamblea-nacional-del-poder-popular), [Print of 1977](https://ufdc.ufl.edu/AA00021730/00001), [Import of Ley 4](https://github.com/lefttocodify/open-world-texts/pull/261)

**The page of Ley 4 has lost articles and changed words.** The import’s description gives every difference from the print of 1977:

- **Articles 60 to 63 are not held.** The page breaks off inside article 60, and goes on inside article 63.
- **No cell must rest on article 109, item 3), alone.** The page has «Fiscalías Provinciales» there, as in item 2). The print of 1977 has «Fiscalías Municipales», which articles 119, 122 and 126 support.
- **No cell must rest on the page’s words alone** in articles 21, item 5), 25, item 3), and 37, item 2), or in the third transitional provision, m), and the fifth, b), which has lost a line.

A text taken from any of the seven pages is marked `tier: secondary`, `authentic: false` and `verification: manual`, and its `publisher` is `Asamblea Nacional del Poder Popular`, the name in `jurisdiction.toml`. Nothing else on the Assembly’s site is opened by this: not its other pages of laws, nor its copies of Gazette issues, nor its bills. If the issue that first published one of these laws is found, the text is taken from it instead. The site’s page «Código Penal» holds Ley 21/1979 and not Ley 62/1987, which shows that each page has to be checked before it is used.

The third is the University of Florida, George A. Smathers Libraries, at `ufdcimages.uflib.ufl.edu`. The library holds the copy, a scan, and is not the publication. **Only 70 page files are open as sources of text, and for two norms only: 22 for Decreto 358/1944, Reglamento de Ciudadanía, with the two later decretos that change it, and 48 for the Constitution of 1976 as first made.** Nothing else in the library is opened by this, not even the other pages of the same volumes. Decreto 358 comes first here, and the Constitution after it.

- **The text of 1944** is on pages 101 to 117 of the *Boletín Oficial del Ministerio de Estado de la República de Cuba*, No. 418, year XLI, March 1944. That is the name on its cover. The library’s catalogue uses an older one, *Boletín oficial de la Secretaría de Estado*. The bulletin is of the ministry that proposed the decree, and ends the text with «(G. O. Marzo 3 de 1944)». [Catalogue](http://ufdc.ufl.edu/AA00037872/00263), [Cover](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00002.jpg)
- **Decreto 1271/1959** is on pages 9 and 10 of the Gazette’s extraordinary issue of 24 April 1959. It changes articles 3, 7, 8 and 12. [Masthead](https://ufdcimages.uflib.ufl.edu/UF/00/01/51/78/00320/00687.jpg)
- **Decreto 2923/1961** is on pages 83 to 85 of *Leyes del Gobierno Provisional de la Revolución*, volume XXVIII, by Editorial Lex, February 1961. It adds to articles 8 and 12. This is a reprint. It prints the number as 2953, but the Gazette’s index of 23 January 1961, the day it was published, has 2923. [Cover](https://ufdcimages.uflib.ufl.edu/AA/00/06/37/75/00028/00001.jpg), [Gazette’s index of that day](https://ufdcimages.uflib.ufl.edu/UF/00/01/51/78/00361/00010.jpg)

They are open because the Gazette’s own files were not found. The Gazette’s record of Decreto 358 links no file and leaves the issue blank. It names only Ley 1312 as changing the decree, so it is not a full list of the changes. No scan of the issue of 3 March 1944 was found in the library’s own series of the Gazette or, by title, on archive.org. For Decretos 1271 and 2923, the Wayback Machine has no capture of a record at the Gazette’s usual address. [Gazette’s record of Decreto 358, archived](https://web.archive.org/web/20210511111800/https://www.gacetaoficial.gob.cu/es/decreto-358-de-1944-de-consejo-de-ministros)

The library serves these texts only as separate page files. The files to use are the JP2 ones, which are larger than the JPEG ones that its pages show. The raw copy of a provision is the file of the page where the provision begins. Decreto 1271 prints articles 7 and 12 whole, and they have the raw copies of its own pages. Where a decreto prints only a part of an article, the mirror’s wording is put together from the wording before it and that part. Its raw copy is then that of the wording before it, and the mirror’s cut entry names the page that prints the part.

The bulletin, in order:

| Printed page | File | SHA-256 | What begins on it of what the mirror is to hold |
| --- | --- | --- | --- |
| 101 | [00017.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00017.jp2) | `67172f77b0b6d13a71111db34f212974bbcaa0cf9b61a85dbe1b31747031fe76` | Articles 1 to 4 |
| 102 | [00018.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00018.jp2) | `213e7d406d1b35bd61d84ceb685432380e3ac61a133eb576d9d215e6d6321c99` | Articles 5 to 8; article 8 runs on to the next page |
| 103 | [00019.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00019.jp2) | `286bd2ea9bbb7d217be6eed9785797ddbdef693f33e6c887db3772c74eb76eb0` | Articles 9 to 11; article 11 runs on |
| 104 | [00020.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00020.jp2) | `28870135d2dfa6e2b97e902303b46f99eb226659b04cb7f757fef67d12f05c81` | Articles 12 to 17; article 17 runs on |
| 105 | [00021.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00021.jp2) | `932636fce530e3633f0fb324322c206d67dab30582caca297229911d3943168d` | Articles 18 to 24; article 24 runs on |
| 106 | [00022.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00022.jp2) | `4c7d225e9b8afdfa4fd79e50f92ae150eed27145846c7471718d24bc0f0f2741` | Articles 25 to 30; article 30 runs on |
| 107 | [00023.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00023.jp2) | `d43b28e40bbdf264e95096923f4ca7462460dacbf25116dd7d9335ae68e1b5cf` | Articles 31 and 32; article 32 runs on |
| 108 | [00024.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00024.jp2) | `fb7e24cc3d776d7e7fcf3d428e322a3dbd36dc51fe1f8826fea8e101ff7f1cd2` | Articles 33 to 35; article 35 runs on |
| 109 | [00025.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00025.jp2) | `18af8377ee3f6652229517fdd938ad84e505a30517fb6b4621afca126af1d452` | Articles 36 to 38 |
| 110 | [00026.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00026.jp2) | `fbf94d3708cc5038fad2c09f286a2c8e15e65a2c14b5c820d57396c2e065aeb8` | None |
| 111 | [00027.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00027.jp2) | `22decc11409eb8103ecab4480d68af8c88d2231249ff3102c8238af1532e605c` | None |
| 112 | [00028.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00028.jp2) | `2a508d03d12b1dfcf2cd2a6d0c80ab37731cdc53375d236fec735169439551af` | None |
| 113 | [00029.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00029.jp2) | `e0995b4b332093c81c463ac491c71b9470849bf0e36ba13870b6f2f6d0ba8037` | None |
| 114 | [00030.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00030.jp2) | `d93e63bd836196f81693fa933607ade6a56050e0aa3d91f5536b9c2d84204870` | None |
| 115 | [00031.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00031.jp2) | `ca5f2e245c0e8d0097ea7eba3b5e17b25c65da9c1b498b98684cb63a137f1dc2` | None |
| 116 | [00032.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00032.jp2) | `044e5292ac19b0574f003d59b498b40e3b7ee8a3853656d049fe2d1181b04e49` | The first transitional and final provision, which runs on |
| 117 | [00033.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/03/78/72/00263/00033.jp2) | `c787e633e731df002f8e955428002595669b49008deb832cc53cd8ec7300edeb` | The other transitional and final provisions |

Files `00026.jp2` to `00031.jp2`, pages 110 to 115, carry no text that the mirror holds: they have only articles 45 to 82 and the end of article 44. Those files are kept in a local evidence folder and not in the evidence store, whose job takes only a file that the mirror names.

Decreto 1271/1959, in the Gazette:

| Printed page | File | SHA-256 | What begins on it |
| --- | --- | --- | --- |
| 9 | [00695.jp2](https://ufdcimages.uflib.ufl.edu/UF/00/01/51/78/00320/00695.jp2) | `bcd0aded61e26df39fee7c11114272158bb481afd75ca73bfd338b7c8593187c` | Article 3 e); article 7, which runs on |
| 10 | [00696.jp2](https://ufdcimages.uflib.ufl.edu/UF/00/01/51/78/00320/00696.jp2) | `d669f19c5c1fd2166d6a3164471baa9dd6aec1cded5a5e749103e2a4886c0ba8` | Article 8 c); article 12 |

Decreto 2923/1961, in the reprint. It prints no article whole, so no text names these files as its raw copy, and they are kept in the local evidence folder too:

| Printed page | File | SHA-256 | What begins on it |
| --- | --- | --- | --- |
| 83 | [00085.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/06/37/75/00028/00085.jp2) | `99d86bfdc74b93759755687b4ecc3f7e2365b9502f220ee8b4d41d6ba76a6be5` | The recitals |
| 84 | [00086.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/06/37/75/00028/00086.jp2) | `362d6051fc29936f85eeb601c8eb5d89fdea10f9f0f0317849206dde3d49a369` | Article 8 c), number 3; the paragraphs added to article 12 |
| 85 | [00087.jp2](https://ufdcimages.uflib.ufl.edu/AA/00/06/37/75/00028/00087.jp2) | `fd1dc9f877daec046dafad600c864f212251980e6d0661e5bedb9a296c85294c` | The clause on its first day |

**Only Título I, articles 1 to 38, and the transitional and final provisions are held.** Título II, on passports, was repealed by Ley 1312, and Título III has the general provisions on procedure. These things limit what a cell can say with these texts:

- **The later changes were not searched for every year.** No source of the years 1964 to 1972 was found, and of 1984 to 2016 only scattered issues were searched. This holds for the whole of Título I.
- **Decreto 1815/1944 changes item 4 of article 16** from 23 June 1944, and its words were not found. So the article has a marker from that day.
- **Decreto 3214/1944 applies items 1) and 2) of the first transitional and final provision to more women**, by an entry in a dictionary of legislation of 1950. Its text was not found. The entry gives no change to the provision’s own words, so the provision has no marker. [The entry, number 2561](https://ufdcimages.uflib.ufl.edu/AA/00/06/49/16/00001/00291.jpg)
- **Four wordings are put together, and no publication prints any of them in one piece:** article 3 from 24 April 1959, article 8 from 24 April 1959 and from 23 January 1961, and article 12 from 23 January 1961. Each is the wording before it, with the part that the later decreto prints put in its place.
- **The issue’s number, 112, rests on other prints**, because no masthead of it was seen. [Import of Decreto 358](https://github.com/lefttocodify/open-world-texts/pull/242)

**The Constitution of 1976 as first made** is in *Constitución de la República de Cuba*, a book of the Ministerio de Justicia of February 1976 that calls itself «Edición oficial». It is not the Gazette. It is open because the issue that first published the Constitution, the Edición Especial No. 2 of 24 February 1976, could not be had: only its first page was seen. [Catalogue](https://ufdc.ufl.edu/AA00097171/00001), [Import of the first wording](https://github.com/lefttocodify/open-world-texts/pull/292)

- **The 48 files are `00022.jp2` to `00069.jp2`,** at `https://ufdcimages.uflib.ufl.edu/AA/00/09/71/71/00001/<file>`. They have the articles, 1 to 141, on printed pages 20 to 67: a file’s number is the printed page’s plus 2.
- **The raw copy of an article is the file of the page where it begins.** The texts held from the book begin on 43 of the files. The import’s description lists those 43 with their SHA-256, and each text in the mirror gives its own. On the other five, `00026.jp2`, `00034.jp2`, `00045.jp2`, `00048.jp2` and `00052.jp2`, none begins.
- **The pages after them, with the Ley de Tránsito Constitucional, are evidence for the first days** and not a source of text. [Where that law begins](https://ufdcimages.uflib.ufl.edu/AA/00/09/71/71/00001/00073.jp2)
- **Article 10 from 29 June 1978 is put together** from the book and from the law of reform of 1978, read in the National Assembly’s print of it. The two pages of that print are named in the mirror’s cut entry. They are evidence and not a source.

The library’s record of the book says of rights: «This item is protected by U.S. (and Cuban) Copyright Law, but a determination was not made as to its copyright status under the laws of other countries. It is made available under a claim of fair use. You are responsible for determining if your use of this item is permitted by copyright and related rights legislation, including exceptions such as fair use or fair dealing.» The mirror takes only the words of the Constitution, and nothing that the book or the library adds. [The library’s record](https://ufdcimages.uflib.ufl.edu/AA/00/09/71/71/00001/AA00097171_00001.mets.xml)

The library’s record of the bulletin says of rights: «The University of Florida George A. Smathers Libraries respect the intellectual property rights of others and do not claim any copyright interest in this item. This item may be protected by copyright but is made available here under a claim of fair use (17 U.S.C. §107) for non-profit research and educational purposes. Users of this work have responsibility for determining copyright status prior to reusing, publishing or reproducing this item for purposes other than what is allowed by fair use or other copyright exemptions. Any reuse of this item in excess of fair use or other copyright exemptions requires permission of the copyright holder. The Smathers Libraries would like to learn more about this item and invite individuals or organizations to contact Digital Services ([UFDC@uflib.ufl.edu](mailto:UFDC@uflib.ufl.edu)) with any additional information they can provide.»

Its record of the Gazette’s volume begins «This item is presumed to be in the public domain» and goes on in much the same words. Its record of the reprint says: «Copyright, Cuba. Permission granted to University of Florida to digitize and display this item for non-profit research and educational purposes. Any reuse of this item in excess of fair use or other copyright exemptions requires permission of the copyright holder.» The mirror takes only the words of the decretos, and nothing that the bulletin, the reprint or the library adds.

A text taken from these files is marked `tier: secondary`, `authentic: false` and `verification: manual`, and its `publisher` is `University of Florida, George A. Smathers Libraries`, the name in `jurisdiction.toml`. If the Gazette’s own page of one of these decretos, or its issue with the Constitution, is found at an address of the Gazette, the text is taken from it instead.

The fourth is the Food and Agriculture Organization of the United Nations, at `faolex.fao.org`, the address of its legal database FAOLEX. FAOLEX holds the copy, a scan, and is not the publication. **Only one file is open as a source of text, and for one norm only: Decreto-Ley 67/1983, De Organización de la Administración Central del Estado.** Nothing else in FAOLEX is opened by this.

The file is [cub1244.pdf](https://faolex.fao.org/docs/pdf/cub1244.pdf), with the SHA-256 `a3a6ccaf1e6b28b1d0d3f46a32f0e84033042113214a33053588b2542423bedd`. It is a scan of the Gazette’s own print: 19 pages, with the head «GACETA OFICIAL», the date «19 de abril de 1983» and the Gazette’s page numbers, 61 to 79. [Archived copy](https://web.archive.org/web/20250129214849/https://faolex.fao.org/docs/pdf/cub1244.pdf)

It is open because the Gazette’s own file was not found. The Gazette’s record of the decree-law links no file and names no issue. [Gazette’s record of Decreto-Ley 67, archived](https://web.archive.org/web/20240530191557/https://www.gacetaoficial.gob.cu/es/decreto-ley-67-de-1983-de-consejo-de-estado)

- **The first page of the scan is cropped.** It begins at the title, so the masthead, the recitals and the words «DECRETO-LEY 67» are not on it.
- **The issue rests on a facsimile of that page.** It is in *Leyes del pueblo, Cuba 1959-1985*, of the Ministerio de Justicia, December 1985, page 41, which is page 42 of the PDF, SHA-256 `f0eb7b1e27720dd7bef6edc3e7a431e0f64d7b4951effe66c20e527bed1cfcf0`. It shows «EXTRAORDINARIA», «MARTES 19 DE ABRIL DE 1983», «Número 9», «Página 61» and «DECRETO-LEY 67». Its title and articles 1 to 3 agree with the scan, and it is torn at article 4. The book is not a source of text. [The book, in the library of the University of Florida](https://ufdcimages.uflib.ufl.edu/AA/00/06/49/18/00001/AA00064918_00001.pdf)
- **The text layer of the scan is poor,** so the text is typed from the page images and not taken from it.

The FAO’s terms say of rights: «Content on the FAO website is protected by copyright.» They let content be «copied, printed and downloaded for private study, research and teaching purposes, and for use in non-commercial products or services», with acknowledgement of the FAO as the source, except where otherwise indicated. They add: «The FAO website may include third party copyright material for which rights and permissions must be obtained from the copyright holder(s) indicated.» The mirror takes only the words of the decree-law, and nothing that FAOLEX adds. [FAO’s terms](https://www.fao.org/contact-us/terms/en/)

A text taken from this file is marked `tier: secondary`, `authentic: false` and `verification: manual`, and its `publisher` is `Food and Agriculture Organization of the United Nations, FAOLEX`, the name in `jurisdiction.toml`. If the Gazette’s own file of the issue is found, the text is taken from it instead.

The fifth is Directorio Cubano, a site of news and services on Cuba, at `www.directoriocubano.com`. It holds copies of the Gazette’s PDF files. **Only three files are open as sources of text, and for one norm each: Resoluciones 18/2025, 18/2023 and 247/2020 of the Ministerio de Finanzas y Precios, on the sales tax.** Nothing else on the site is opened by this, not even the other norms in the same three files.

| Issue | File | SHA-256 | Norm |
| --- | --- | --- | --- |
| No. 8 Ordinaria, 5 February 2025 | [gaceta.pdf](https://www.directoriocubano.com/wp-content/uploads/dc-gaceta/archive/pdf/2025/02/ordinaria/008/gaceta.pdf) | `15d7ec53b7dd1598dffa307c144f1071683eecbb50e5bb9f32e053d901d8126f` | Resolución 18/2025, `GOC-2025-31-O8`, printed pages 81 to 83 |
| No. 14 Ordinaria, 10 February 2023 | [gaceta.pdf](https://www.directoriocubano.com/wp-content/uploads/dc-gaceta/archive/pdf/2023/02/ordinaria/014/gaceta.pdf) | `0ac98d2026bba4b24127e420f6842d84b0777f9768c647b41f29c76660e90ace` | Resolución 18/2023, `GOC-2023-134-O14`, printed pages 239 to 241 |
| No. 52 Extraordinaria, 29 September 2020 | [gaceta.pdf](https://www.directoriocubano.com/wp-content/uploads/dc-gaceta/archive/pdf/2020/09/extraordinaria/052/gaceta.pdf) | `4cbc4f46363efa515cfc16ef68750b6ad480ea70e03ec99caccbabc4d06e380c` | Resolución 247/2020, `GOC-2020-612-EX52`, printed pages 451 and 452 |

They are open because the Gazette’s own files could not be had. The Gazette’s page of No. 8 of 2025 links one file, `goc-2025-o8_0.pdf`, and no capture of it was found in the Wayback Machine, under that name or three others. For No. 14 of 2023 the archive has the Gazette’s record of the resolution, and no capture of the page of the issue, or of its file under eight names. For No. 52 of 2020 no capture of the file was found under the names `goc-2020-ex52.pdf`, `goc-2020-ex52_0.pdf` and `goc-2020-ex52.rar`. Legalis’s copies of the issues of 2025 and 2023 could not be had either. [Gazette’s page of No. 8 of 2025, archived](https://web.archive.org/web/20251205123307/https://www.gacetaoficial.gob.cu/es/gaceta-oficial-no-8-ordinaria-de-2025), [Gazette’s record of Resolución 18/2023, archived](https://web.archive.org/web/20260514054723/https://www.gacetaoficial.gob.cu/es/resolucion-18-de-2023-de-ministerio-de-finanzas-y-precios)

- **A second site has the files of 2025 and 2023, byte for byte.** It is CiberCuba, a news site. It is named as evidence and is not open as a source. A comment on the request for the texts reports that four other files of the Gazette there have the same SHA-256 as the archive’s captures of the Gazette’s own. That comparison was not repeated. [CiberCuba’s No. 8 of 2025](https://www.cibercuba.com/s/gacetaoficial/pdf/goc-2025-o8_0.pdf), [CiberCuba’s No. 14 of 2023](https://www.cibercuba.com/s/gacetaoficial/pdf/goc-2023-o14.pdf), [The comment](https://github.com/lefttocodify/open-world-texts/issues/278#issuecomment-8069769972)
- **Resolución 247/2020 rests on this one copy.** CiberCuba has no file of No. 52 of 2020 under the names tried.
- **None of the three files could be compared with a capture of the Gazette’s own,** since none was found.
- **Sixteen other files of Directorio Cubano are the Gazette’s own, byte for byte.** Each has the same SHA-256 as an archive’s capture of the Gazette’s file. They are the Ordinarias No. 34 of 2015, 9 of 2016, 24 of 2017, 32 of 2018, 62 and 63 of 2019, 19 of 2021, 82 of 2023, and 73 and 82 of 2026, and the Extraordinarias No. 53 of 2014, 8 of 2015, 12 of 2016, 69 of 2020, and 4 and 68 of 2021. This shows nothing of the files not compared. [Import of the fourteen resolutions](https://github.com/lefttocodify/open-world-texts/pull/293)
- **A corrected file of No. 14 of 2023 may exist.** Nothing that was found settles it.

The site’s terms say of its own work: «El diseño, código, estructura, marcas, bases de datos y contenidos propios de Directorio Cubano están protegidos.» The mirror takes only the words of the three resolutions, and nothing that the site adds. [Terms of Directorio Cubano](https://www.directoriocubano.com/servicios/terminos-y-condiciones/)

A text taken from these files is marked `tier: secondary`, `authentic: false` and `verification: manual`, and its `publisher` is `Directorio Cubano`, the name in `jurisdiction.toml`. If the Gazette’s own file of an issue is found, the text is taken from it instead.

## Languages

The official issues checked publish the authentic wording in Spanish (`es`). The proposed language for snapshots and cell citations is Spanish. [National Assembly’s legislative work](https://www.parlamentocubano.gob.cu/labor-legislativa)

## How texts are cut

Record the kind of instrument, its number and year where given, the issuing body, the article or named provision, and the Gazette issue locator. The Gazette’s help says instruments published from 2016 receive a registration number of the form `GOC-<publication-year>-<registration-number>-<edition-code><issue-number>`. The help lists `O` for *Ordinaria*, `EX` for *Extraordinaria*, `EXE` for *Extraordinaria Especial*, `ES` for *Especial* and `OS` for *Ordinaria Especial*. An instrument’s year can differ from the year in its Gazette registration. [Archived Gazette help](https://web.archive.org/web/20260728173022/https://www.gacetaoficial.gob.cu/es/ayuda), [Ordinary issue on the Assembly site](https://www.parlamentocubano.gob.cu/sites/default/files/documento/2026-05/goc-2026-o39.pdf)

For the first imports, the proposed norm id is the original publication’s registration number in lowercase. Keep that id when an amendment or a later concordance supplies another wording. Cut one snapshot per article or individually headed provision. For example, the proposed id for article 2 of the Constitution is `goc-2019-406-ex5/articulo-2`. For a named final provision, use a level such as `disposicion-final-segunda`. A citation of a paragraph uses its whole article’s snapshot. A norm first published before 2016 has no registration number. The mirror’s contract gives it an id from the issue that first published it and from its own heading: Ley 105, in extraordinary issue 4 of 2009, is `go-2009-ex4-ley-105`. The pinned mirror holds two of these norms, Ley 105 and Decreto-Ley 224. [Original Constitution issue PDF capture](https://web.archive.org/web/20261015001003/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2019-ex5_0.pdf), [Pinned mirror’s provision id rules](https://github.com/lefttocodify/open-world-texts/blob/f665a6c622195b8004d32f5308852364cf92b4b4/schemas/README.md#where-files-live), [Mirror’s id rule for Cuba](https://github.com/lefttocodify/open-world-texts/blob/5f8ed08021604e52d723f095cb511f4d29a59d86/schemas/README.md#provision-ids-from-cubas-gazette), [Mirror’s id rule for older norms](https://github.com/lefttocodify/open-world-texts/blob/5f8ed08021604e52d723f095cb511f4d29a59d86/schemas/README.md#norms-without-a-registration-number)

## Calendar

The Gazette dates its issues in the Gregorian calendar (`gregory`), often spelling out the month on the masthead and using day, month and year in the page header. The masthead dates publication. Look for the date in force in the wording’s commencement provision, often among the final provisions. It can give a day or count from publication. Use the amending instrument’s commencement provision for the wording it changes. A consolidated issue’s masthead dates that edition. The mirror records the date the wording came into force where the publisher gives it, with the first retrieval date as the fallback under its contract. [Special issue PDF capture](https://web.archive.org/web/20260115215737/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2026-es1.pdf), [Pinned mirror’s dating rule](https://github.com/lefttocodify/open-world-texts/blob/f665a6c622195b8004d32f5308852364cf92b4b4/schemas/README.md#where-files-live)

## Licence

The official legal wording is open for reuse. Cuba’s copyright act excludes official legislative, administrative and judicial texts and their official translations from its protection. [Gazette copyright issue O122](https://web.archive.org/web/20250710164712/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2022-o122.pdf)

The archived Gazette site displays a DESOFT rights notice in its footer. Reuse of website content and editorial additions, such as annotations in concorded editions, needs a separate review. [Archived Gazette site](https://web.archive.org/web/20261114081941/https://www.gacetaoficial.gob.cu/es)

The pinned mirror accepts the licence id `cu-ley-154-2022-art-9` for this reuse basis. It covers the official wording alone, and `jurisdiction.toml` records the Gazette as the publisher under it. [Pinned licences](https://github.com/lefttocodify/open-world-texts/blob/97b4b9c0d5c628c3b7db94ae97278391ad63ac92/tools/licences.toml)

`jurisdiction.toml` records Legalis under the same id. The id covers the official wording, in Legalis’s copy as in the Gazette’s. It does not cover what elTOQUE adds: its summaries, labels, status and glossary, and the rest of the content of its pages. The text that Legalis’s pages show for a norm is left out for its quality, as [Publishers](#publishers) says, and not for its rights. The Assembly is recorded under that id too, for the wording of the seven laws on its seven open pages and for nothing that the pages add. The elTOQUE pages checked show a copyright notice, «© elTOQUE es un proyecto de Mas Voces Foundation», and no licence for elTOQUE’s own content. [Archived launch article](https://web.archive.org/web/20250317233819/https://eltoque.com/es/legalis-nueva-plataforma-para-entender-las-leyes-cubanas)

## Instruments the cells rely on

The pinned mirror holds 145 Cuban instruments. The issue references above document the publisher’s formats for future imports. [Pinned manifest](https://github.com/lefttocodify/open-world-texts/blob/ce5cb7ba5818d34b0cb330550ea5b87b589809f8/manifest.json)

| Instrument | Id in the mirror | Rank | In force from |
| --- | --- | --- | --- |
| Decreto 358/1944, Reglamento de Ciudadanía: Título I and the transitional and final provisions only; repealed from 1 November 2026 | `go-1944-na112-decreto-358` | regulation | 3 March 1944, its publication; it states no day |
| Constitución de la República of 1976, as reformed in 1992 and 2002; repealed from 10 April 2019 | `go-1976-es2-constitucion-p3` | constitution | 13 July 1992 is the first day held; its entry names no day, see below |
| Ley 1312/1976, Ley de Migración; repealed from 1 November 2026 | `go-1976-o19-ley-1312` | statute | 23 November 1976 |
| Ley 4/1977, Ley de Organización del Sistema Judicial; Book Three repealed from 8 June 1984, Book One and the transitional and final provisions from 1 January 1991, and Book Two from 1 January 1998 | `go-1977-o31-ley-4` | statute | 12 August 1977 |
| Decreto 26/1978, Reglamento de la Ley de Migración; repealed from 1 November 2026 | `go-1978-o25-decreto-26` | regulation | 31 July 1978 |
| Ley 21/1979, Código Penal; repealed from 30 April 1988 | `go-1979-o3-ley-21` | statute | 1 November 1979 |
| Ley 37/1982, Ley Electoral; repealed from 2 November 1992, but for articles 133 to 165, which end on 23 September 1999 | `go-1982-ex42-ley-37` | statute | 18 September 1982 |
| Decreto-Ley 67/1983, on the organisation of the central administration of the State; most of it repealed from 13 August 2010, see below | `go-1983-ex9-decreto-ley-67` | decree | 19 April 1983 |
| Ley 51/1985, Ley del Registro del Estado Civil; repealed from 16 September 2026 | `go-1985-o50-ley-51` | statute | 1 January 1986 |
| Ley 54/1985, Ley de Asociaciones | `go-1985-ex19-ley-54` | statute | 1 June 1986 |
| Ley 59/1987, Código Civil | `go-1987-ex9-ley-59` | statute | 12 April 1988 |
| Ley 62/1987, Código Penal; repealed from 29 November 2022 | `go-1987-es3-ley-62` | statute | 30 April 1988 |
| Ley 70/1990, de los Tribunales Populares; repealed from 1 January 1998 | `go-1990-exe25-ley-70` | statute | 1 January 1991, but for its first transitional provision, see below |
| Reglamento de los Tribunales Populares (Ley 70), approved by Acuerdo 5/1991 of the Consejo de Gobierno of the Tribunal Supremo Popular; repealed from 2 February 1998 | `go-1991-ex2-reglamento-p7` | agreement | 22 February 1991, its publication; it states no day |
| Ley 72/1992, Ley Electoral; repealed from 13 July 2019 | `go-1992-ex9-ley-72` | statute | 2 November 1992 |
| Decreto-Ley 147/1994, on the reorganisation of the central bodies of the State; repealed from 9 November 2026 | `go-1994-ex2-decreto-ley-147` | decree | 21 April 1994 |
| Ley 75/1994, De la Defensa Nacional | `go-1995-o1-ley-75` | statute | 24 February 1995 |
| Ley 77/1995, de la Inversión Extranjera; repealed from 28 June 2014 | `go-1995-ex3-ley-77` | statute | 6 September 1995 |
| Reglamento de la Asamblea Nacional del Poder Popular of 1996; repealed from 16 January 2020 | `go-1996-o48-reglamento-p758` | regulation | 27 December 1996 |
| Decreto-Ley 170/1997, Del Sistema de Medidas de Defensa Civil | `go-1997-o16-decreto-ley-170` | decree | 19 May 1997 |
| Ley 82/1997, De los Tribunales Populares; repealed from 1 January 2022 | `go-1997-ex8-ley-82` | statute | 1 January 1998 |
| Ley 83/1997, De la Fiscalía General de la República; repealed from 10 May 2023 | `go-1997-ex8-ley-83` | statute | 1 January 1998 |
| Reglamento de la Ley de los Tribunales Populares (Ley 82), approved by Acuerdo 46/1997 of the Consejo de Gobierno of the Tribunal Supremo Popular; repealed from 19 January 2022 | `go-1998-o7-reglamento-p103` | agreement | 2 February 1998, its publication; it states no day |
| Reglamento of Ley 83, approved by an Acuerdo of the Council of State of 30 November 1998; repealed from 10 May 2023 | `go-1998-o63-acuerdo-p1045` | agreement | 18 December 1998 |
| Ley 89/1999, on the recall of those elected to the people’s power; repealed from 23 December 2020 | `go-1999-o62-ley-89` | statute | 23 September 1999 |
| Decreto-Ley 195/1999, on the choice and election of lay judges; repealed from 1 January 2022 | `go-1999-o52-decreto-ley-195` | decree | 25 December 1999 |
| Decreto-Ley 196/1999, on the work with cuadros of the State and the Government; repealed from 17 June 2021 | `go-1999-ex4-decreto-ley-196` | decree | 15 April 2000 |
| Decreto-Ley 197/1999, on the labour relations of designated managers and officials; repealed from 27 March 2023 | `go-1999-ex4-decreto-ley-197` | decree | 15 April 2000 |
| Decreto-Ley 217/2001, social security of the members of agricultural production cooperatives; repealed from 1 October 2012 | `go-2001-ex3-decreto-ley-217` | decree | 22 February 2001 |
| Decreto-Ley 224/2001, Del Servicio Militar | `go-2001-o75-decreto-ley-224` | decree | 25 October 2001 |
| Ley 97/2002, De los Tribunales Militares; repealed from 1 February 2022 | `go-2003-ex7-ley-97` | statute | 9 May 2003 |
| Resolución 11/2005 of the Ministerio de Trabajo y Seguridad Social, on the minimum wage; repealed from 1 January 2021 | `go-2005-ex12-resolucion-11` | regulation | 1 May 2005 |
| Resolución 30/2005 of the same ministry, on the single wage scale; repealed from 1 January 2021 | `go-2006-o16-resolucion-30` | regulation | 28 March 2006, its publication; it states no day |
| Decreto-Ley 248/2007, on identity papers and the register of electors | `go-2007-ex32-decreto-ley-248` | decree | 2 July 2007, its publication; it states no day |
| Decreto-Ley 247/2007, social security of the holders of land in usufruct for tobacco, coffee and cocoa; repealed from 1 October 2012 | `go-2007-ex31-decreto-ley-247` | decree | 29 December 2007, by our count, see below |
| Ley 105/2008, de Seguridad Social | `go-2009-ex4-ley-105` | statute | 22 January 2009 |
| Decreto 283/2009, Reglamento de la Ley de Seguridad Social | `go-2009-ex13-decreto-283` | regulation | 24 April 2009, its publication; it states no day |
| Ley 107/2009, De la Contraloría General de la República; repealed from 30 May 2023 | `go-2009-ex29-ley-107` | statute | 1 August 2009 |
| Decreto-Ley 270/2010, social security of creators and artists; repealed from 7 October 2013 | `go-2010-ex8-decreto-ley-270` | decree | 4 February 2010 |
| Decreto-Ley 272/2010, on the Council of Ministers; repealed from 22 January 2021 | `go-2010-o33-decreto-ley-272` | decree | 13 August 2010 |
| Ley 110/2010, on the provinces and municipalities; the new division takes full effect later, see below | `go-2010-ex23-ley-110` | statute | 2 September 2010 |
| Decreto-Ley 278/2010, social security of the self-employed; repealed from 18 September 2021 | `go-2010-exe11-decreto-ley-278` | decree | 1 October 2010 |
| Decreto-Ley 297/2012, social security of the members of agricultural production cooperatives; repealed from 3 December 2024 | `go-2012-ex43-decreto-ley-297` | decree | 1 October 2012 |
| Decreto-Ley 298/2012, social security of the holders of land in usufruct; repealed from 3 December 2024 | `go-2012-ex43-decreto-ley-298` | decree | 1 October 2012 |
| Decreto-Ley 306/2012, social security of the members of non-agricultural cooperatives; repealed from 18 September 2021 | `go-2012-ex53-decreto-ley-306` | decree | 11 December 2012 |
| Ley 113/2012, Del Sistema Tributario | `go-2012-o53-ley-113` | statute | 1 January 2013 |
| Ley 114/2012, the State’s budget for 2013; its effect ended with that year | `go-2012-ex56-ley-114` | statute | 1 January 2013 |
| Decreto-Ley 312/2013, social security of creators, artists, technical and support staff | `go-2013-ex28-decreto-ley-312` | decree | 7 October 2013 |
| Decreto-Ley 80/2023, special social security regime of the farming and forestry sector | `goc-2024-341-o49` | decree | 3 December 2024 |
| Ley 117/2013, the State’s budget for 2014; its effect ended with that year | `go-2014-ex5-ley-117` | statute | 1 January 2014 |
| Ley 116/2013, Código de Trabajo; repealed from 25 September 2026 | `go-2014-ex29-ley-116` | statute | 18 June 2014 |
| Decreto 326/2014, Reglamento del Código de Trabajo; repealed from 25 September 2026 | `go-2014-ex29-decreto-326` | regulation | 18 June 2014 |
| Ley 118/2014, de la Inversión Extranjera | `go-2014-ex20-ley-118` | statute | 28 June 2014 |
| Decreto 325/2014, Reglamento de la Ley de la Inversión Extranjera | `go-2014-ex20-decreto-325` | decree | 28 June 2014 |
| Resolución 16/2014 of the Ministerio de Trabajo y Seguridad Social, on work under foreign investment; repealed from 1 September 2018 | `go-2014-ex20-resolucion-16` | regulation | 28 June 2014 |
| Ley 119/2014, the State’s budget for 2015; its effect ended with that year | `go-2015-ex1-ley-119` | statute | 1 January 2015 |
| Resolución 20/2015 of the Ministerio de Trabajo y Seguridad Social, on the staff of foreign entities; its end is not known, see below | `go-2015-o40-resolucion-20` | regulation | 29 September 2015, its publication; it states no day |
| Ley 120/2015, the State’s budget for 2016; its effect ended with that year | `goc-2016-18-ex1` | statute | 1 January 2016 |
| Resolución 249/2015 of the Ministerio de Justicia, Reglamento de la Ley del Registro del Estado Civil; repealed from 16 September 2026 | `go-2015-ex38-resolucion-249` | regulation | 4 January 2016 |
| Ley 122/2016, the State’s budget for 2017; its effect ended with that year | `goc-2016-1058-ex47` | statute | 1 January 2017 |
| Decreto-Ley 344/2016, social security of the military | `goc-2017-20-ex3` | decree | 17 January 2017, its publication; it states no day |
| Decreto-Ley 352/2017, on citizenship by birth abroad; repealed from 1 November 2026 | `goc-2017-908-ex63` | decree | 1 January 2018 |
| Ley 125/2017, the State’s budget for 2018; its effect ended with that year | `goc-2017-901-o48` | statute | 1 January 2018 |
| Decreto-Ley 351/2017, social security of the members of the basic units of cooperative production; repealed from 25 April 2021 | `goc-2018-54-ex12` | decree | 6 February 2018 |
| Resolución 14/2018 of the Ministerio de Trabajo y Seguridad Social, on work under foreign investment; repealed from 1 January 2021 | `goc-2018-503-ex38` | regulation | 1 September 2018 |
| Ley 126/2018, the State’s budget for 2019; its effect ended with that year | `goc-2019-01-ex1` | statute | 1 January 2019 |
| Constitución de la República | `goc-2019-406-ex5` | constitution | 10 April 2019 |
| Resolución 25/2019, on the wage scale of the budgeted sector; repealed from 1 January 2021 | `goc-2019-628-ex13` | regulation | 1 July 2019 |
| Ley 127/2019, Ley Electoral | `goc-2019-735-o60` | statute | 13 July 2019 |
| Ley 130/2019, the State’s budget for 2020; its effect ended with that year | `goc-2020-15-ex4` | statute | 1 January 2020 |
| Ley 132/2019, on the municipal assemblies and the people’s councils | `goc-2020-48-ex5` | statute | 16 January 2020 |
| Ley 131/2019, on the National Assembly and the Council of State | `goc-2020-49-ex6` | statute | 16 January 2020 |
| Acuerdo 24/2020 of the Council of State, on who elects the judges of the provincial and municipal courts; its effect ended on 1 January 2022, by our reading, see below | `goc-2020-245-o23` | agreement | 25 March 2020, its publication; it states no day |
| Acuerdo of the Council of State of 13 December 2019, on the day when the governors take office | `goc-2020-228-o23` | agreement | 25 March 2020, its publication; it states no day |
| Decreto-Ley 382/2019, social security of seafarers | `goc-2020-480-o48` | decree | 9 July 2020 |
| Resolución 467/2019 of the Ministerio del Transporte, on hiring seafarers for foreign shipowners | `goc-2020-482-o48` | regulation | 9 July 2020 |
| Ley 135/2020, on the recall of those elected to the people’s power | `goc-2020-932-o88` | statute | 23 December 2020 |
| Ley 136/2020, on the President and the Vice President of the Republic | `goc-2020-933-o89` | statute | 24 December 2020 |
| Ley 137/2020, the State’s budget for 2021; its effect ended with that year | `goc-2021-09-ex2` | statute | 1 January 2021 |
| Decreto-Ley 21/2020, which amends the tax law | `goc-2020-783-ex68` | decree | 1 January 2021 |
| Decreto-Ley 19/2020, on the pensions of the special social security regimes | `goc-2020-781-ex68` | decree | 1 January 2021 |
| Resolución 29/2020, on the minimum wage and the wage scale | `goc-2020-794-ex69` | regulation | 1 January 2021 |
| Resolución 33/2020 of the Ministerio de Trabajo y Seguridad Social, on work under foreign investment; repealed from 3 September 2026 | `goc-2020-798-ex69` | regulation | 1 January 2021 |
| Resolución 42/2020, on the pay of workers in the Zona Especial de Desarrollo Mariel; repealed from 1 October 2021 | `goc-2020-807-ex69` | regulation | 1 January 2021 |
| Ley 134/2020, on the Council of Ministers | `goc-2020-931-o88` | statute | 22 January 2021 |
| Resolución 21/2021 of the Ministerio de Finanzas y Precios, sales tax on farm products | `goc-2021-195-o19` | regulation | 19 February 2021, its publication; it states no day |
| Decreto-Ley 13/2020, on the work with cuadros of the State and the Government and their reserves | `goc-2021-279-o30` | decree | 17 June 2021 |
| Decreto Presidencial 208/2021, Reglamento of Decreto-Ley 13 | `goc-2021-280-o30` | regulation | 17 June 2021 |
| Decreto-Ley 27/2020, social security of athletes | `goc-2021-218-o26` | decree | 10 March 2021, its publication; it states no day |
| Decreto-Ley 5/2020, social security of the members of the basic units of cooperative production; repealed from 3 December 2024 | `goc-2020-672-o74` | decree | 25 April 2021 |
| Decreto-Ley 40/2021, social security of the members of the Ministry of the Interior | `goc-2021-635-o74` | decree | 1 August 2021 |
| Decreto-Ley 48/2021, social security of the self-employed and of the private sector; repealed from 18 September 2024 | `goc-2021-779-o94` | decree | 18 September 2021 |
| Resolución 348/2021 of the Ministerio de Finanzas y Precios, on taxes, finance and prices of non-agricultural cooperatives; repealed from 16 January 2024 | `goc-2021-791-o94` | regulation | 18 September 2021 |
| Resolución 350/2021 of the Ministerio de Finanzas y Precios, on taxes, finance and prices of micro, small and medium companies; repealed from 16 January 2024 | `goc-2021-793-o94` | regulation | 18 September 2021 |
| Resolución 78/2021, on the pay of workers in the Zona Especial de Desarrollo Mariel | `goc-2021-927-ex87` | regulation | 1 October 2021, before its publication, see below |
| Decreto-Ley 57/2021, working status and social security of creators in social communication | `goc-2021-1123-ex103` | decree | 10 December 2021, its publication; it states no day |
| Decreto-Ley 56/2021, on maternity and the responsibility of families | `goc-2021-1134-o145` | decree | 14 December 2021 |
| Ley 140/2021, De los Tribunales de Justicia | `goc-2021-1070-o137` | statute | 1 January 2022 |
| Acuerdo 87/2022 of the Consejo de Gobierno of the Tribunal Supremo Popular, Reglamento de la Ley de los Tribunales de Justicia (Ley 140) | `goc-2022-100-ex9` | agreement | 19 January 2022, before its publication, see below |
| Ley 141/2021, Código de Procesos | `goc-2021-1071-o138` | statute | 1 January 2022 |
| Ley 144/2021, the State’s budget for 2022; its effect ended with that year | `goc-2022-14-ex1` | statute | 1 January 2022 |
| Decreto-Ley 58/2021, which amends Decreto-Ley 13 | `goc-2021-1177-ex105` | decree | 22 January 2022 |
| Decreto-Ley 59/2021, on the limits of Banes and Antilla | `goc-2022-102-o10` | decree | 31 January 2022 |
| Ley 146/2021, De los Tribunales Militares | `goc-2022-105-ex11` | statute | 1 February 2022 |
| Resolución 16/2022 of the Ministerio de Finanzas y Precios, sales tax on farm products, for the operations of 2022 | `goc-2022-123-o13` | regulation | 7 February 2022 |
| Acuerdo 426/2022 of the Consejo de Gobierno of the Tribunal Supremo Popular, Reglamento de la Ley de los Tribunales Militares (Ley 146) | `goc-2022-652-o60` | agreement | 13 June 2022 |
| Ley 153/2022, Del Proceso de Amparo de los Derechos Constitucionales | `goc-2022-734-o74` | statute | 15 July 2022 |
| Ley 156/2022, Código de las Familias | `goc-2022-919-o99` | statute | 27 September 2022 |
| Decreto-Ley 65/2022, social security in local development projects; repealed from 18 September 2024 | `goc-2022-961-o103` | decree | 11 November 2022 |
| Ley 151/2022, Código Penal | `goc-2022-861-o93` | statute | 29 November 2022 |
| Ley 152/2022, Ley de Ejecución Penal | `goc-2022-862-o94` | statute | 29 November 2022 |
| Ley 157/2022, the State’s budget for 2023; its effect ended with that year | `goc-2022-1172-ex88` | statute | 1 January 2023 |
| Directiva 1/2022 of the Consejo de Defensa Nacional, on reducing the risk of disasters | `goc-2022-1137-o130` | other | 19 January 2023 |
| Decreto-Ley 67/2022, on the labour relations of officials and other designated workers | `goc-2022-1166-o133` | decree | 27 March 2023 |
| Ley 160/2022, De la Fiscalía General de la República | `goc-2023-56-o5` | statute | 10 May 2023 |
| Decreto Presidencial 679/2023, Reglamento of Ley 160 | `goc-2023-871-o100` | regulation | 19 October 2023 |
| Decreto-Ley 71/2023, which amends Decreto-Ley 56 | `goc-2023-411-o41` | decree | 10 May 2023 |
| Decreto-Ley 73/2023, social security of Cubans who represent foreign commercial offices | `goc-2023-733-o79` | decree | 17 August 2023 |
| Ley 158/2022, De la Contraloría General de la República | `goc-2023-181-o21` | statute | 30 May 2023 |
| Ley 164/2023, the State’s budget for 2024; its effect ended with that year | `goc-2023-1056-o126` | statute | 1 January 2024 |
| Resolución 305/2023 of the Ministerio de Finanzas y Precios, sales tax on farm products, for 2024 | `goc-2024-14-o5` | regulation | 16 January 2024, its publication; it states no day |
| Resolución 306/2023 of the Ministerio de Finanzas y Precios, on taxes, finance and prices of micro, small and medium companies | `goc-2024-15-o5` | regulation | 16 January 2024, its publication; it states no day |
| Resolución 307/2023 of the Ministerio de Finanzas y Precios, on taxes, finance and prices of non-agricultural cooperatives | `goc-2024-16-o5` | regulation | 16 January 2024, its publication; it states no day |
| Decreto-Ley 81/2023, on the work of persons deprived of liberty | `goc-2024-19-o6` | decree | 17 March 2024 |
| Decreto-Ley 84/2024, which amends Decreto-Ley 56 | `goc-2024-329-ex36` | decree | 28 May 2024 |
| Decreto-Ley 92/2024, social security of the self-employed, of the private sector and of the holders of local development projects | `goc-2024-444-o78` | decree | 18 September 2024 |
| Ley 174/2024, the State’s budget for 2025; its effect ended with that year | `goc-2024-713-o127` | statute | 1 January 2025 |
| Ley 167/2023, on complaints and petitions | `goc-2024-685-o123` | statute | 13 March 2025 |
| Ley de Reforma Constitucional | `goc-2025-418-ex56` | statute | 18 July 2025 |
| Decreto-Ley 105/2025, which amends Decreto-Ley 344 | `goc-2025-336-o68` | decree | 31 July 2025 |
| Decreto-Ley 85/2024, social security of workers who contract on their own to work abroad | `goc-2025-569-ex89` | decree | 16 December 2025 |
| Ley 181/2025, the State’s budget for 2026 | `goc-2025-594-o99` | statute | 1 January 2026 |
| Resolución 348/2025 of the Ministerio de Finanzas y Precios, sales tax on farm products, for 2026 | `goc-2025-596-o99` | regulation | 1 January 2026 |
| Ley 178/2025, Código de la niñez, adolescencias y juventudes | `goc-2026-128-o11` | statute | 28 January 2026 |
| Resolución 14/2026, on the minimum wage | `goc-2026-393-o60` | regulation | 1 July 2026 |
| Resolución 15/2026, on the wage scale of the budgeted sector | `goc-2026-394-o60` | regulation | 1 July 2026 |
| Resolución 56/2026 of the Ministerio de Trabajo y Seguridad Social, on work under foreign investment | `goc-2026-489-o73` | regulation | 3 September 2026 |
| Ley 180/2025, Del Registro Civil | `goc-2026-227-o26` | statute | 16 September 2026 |
| Resolución 61/2026 of the Ministerio de Justicia, Reglamento de la Ley 180 | `goc-2026-228-o26` | regulation | 16 September 2026 |
| Ley 189/2026, Código de Trabajo | `goc-2026-540-o78` | statute | 25 September 2026 |
| Resolución 62/2026 of the Ministerio de Trabajo y Seguridad Social, on the staff of foreign representations | `goc-2026-580-o82` | regulation | 2 October 2026 |
| Ley 171/2024, Ley de Migración | `goc-2026-290-o39` | statute | 1 November 2026 |
| Ley 172/2024, Ley de Ciudadanía | `goc-2026-291-o39` | statute | 1 November 2026 |
| Ley 173/2024, Ley de Extranjería | `goc-2026-292-o39` | statute | 1 November 2026 |
| Decreto 136/2025, Reglamento de la Ley de Migración | `goc-2026-293-o39` | regulation | 1 November 2026 |

The mirror holds the Constitution as the Gazette first published it on 10 April 2019, with the registration number `GOC-2019-406-EX5`. It holds all its 246 provisions: articles 1 to 229, and the special, transitional and final provisions. They were taken by hand from a web archive’s capture of the issue’s PDF. The preamble is not held, because the mirror’s contract does not count a preamble as a provision. [Constitution in the mirror](https://github.com/lefttocodify/open-world-texts/tree/73bd99dad123dbd89fe7a1c2d86afb477cf11186/CU/goc-2019-406-ex5), [Original Constitution issue PDF capture](https://web.archive.org/web/20261015001003/https://www.gacetaoficial.gob.cu/sites/default/files/goc-2019-ex5_0.pdf), [Mirror’s contract on what a cut leaves out](https://github.com/lefttocodify/open-world-texts/blob/c85be606e1a8b187f1c036263255c0e2d4eaa9c9/schemas/README.md#texts-cut-entry2-a-line-of-manifestfoldercutsxxjsonl)

Article 127, on the requirements to be President of the Republic, is held in two wordings: that of the 2019 issue, from 10 April 2019, and the one that the reform law prints, from 18 July 2025. That law, `GOC-2025-418-EX56`, in the Gaceta Oficial No. 56 Extraordinaria of 16 September 2025, took out the article’s second paragraph, which set an age limit of sixty years to be elected for a first term. Its first final provision puts it in force from its approval, on 18 July 2025. The mirror holds the law’s one article and its two final provisions, taken by hand from Common Crawl’s capture of the issue’s PDF. [Article 127 from 18 July 2025 in the mirror](https://github.com/lefttocodify/open-world-texts/blob/73bd99dad123dbd89fe7a1c2d86afb477cf11186/CU/goc-2019-406-ex5/articulo-127%402025-07-18.es.md), [Reform law in the mirror](https://github.com/lefttocodify/open-world-texts/tree/73bd99dad123dbd89fe7a1c2d86afb477cf11186/CU/goc-2025-418-ex56), [Archived page of issue 56](https://web.archive.org/web/20250917162613/https://www.gacetaoficial.gob.cu/es/gaceta-oficial-no-56-extraordinaria-de-2025)

The mirror holds Decreto 358 in part, from the University of Florida’s scans, as [Publishers](#publishers) says, and the other 144 whole, but for the wording of one article of Ley 117, for Annex IV of Resolución 61, for articles 60 to 63 of Ley 4 and for articles 7, 8, 10 and 18 of Decreto-Ley 147. Ley 4, Ley 21, Ley 37, Ley 51, Ley 54 and Ley 59 come from the National Assembly’s pages, and Decreto-Ley 67 from FAOLEX’s scan, as [Publishers](#publishers) says. Ley 1312, Decreto 26, Ley 62 and Decretos-Leyes 196 and 197 come from texts that the Gazette brought up to date, and the Constitution of 1976 from the Gazette’s official print of 2003 and the prints of its reforms, as said below. The other hundred and thirty-one are held as the Gazette first published them, each taken by hand from a web archive’s capture of the issue’s file. The wordings that Decreto-Ley 140 gives Ley 105 and Decretos-Leyes 57, 73, 80, 85, 92, 312 and 382, those that Decreto 186 gives Decreto 283, the corrected wordings of Resolución 15 and of the Reglamento of Ley 70, and that of Ley 181’s article 41, all described below, are the exceptions. The description of each import says how its day in force was settled, which later changes were looked for, and what was not checked. Where a later norm prints a provision’s new wording whole, the mirror holds that wording too, from its own day: in Decreto 358, articles 7 and 12, by Decreto 1271/1959; in Ley 120, article 73, by Ley 121/2016; in Ley 126, articles 6, 28 and 75, by Decreto-Ley 378/2019; in Ley 130, articles 4 and 54, by Decretos-Leyes 12/2020 and 24/2020, and article 76, by Decreto-Ley 24/2020; in Ley 37, articles 47 and 107, by Ley 55/1986; in Decreto-Ley 67, article 29, by Decreto-Ley 303/2012, article 35, by Decreto-Ley 324/2014, and article 37, by Decreto-Ley 25/2020; in Ley 51, sixteen articles, by Ley 156/2022; in Resolución 249, thirteen articles, said below; in Decreto-Ley 344, articles 10, 22, 56 and 60, by Decreto-Ley 105/2025; in Decreto 26, 33 wordings, said below; in Ley 1312, articles 1, 2, 3, 9, 13, 14 and 15 and the new articles 23, 24 and 25, by Decreto-Ley 302/2012, and articles 4, 5, 7 and 12, by Decreto-Ley 327/2015; in Decreto-Ley 56, by Decretos-Leyes 71 and 84; in Decreto-Ley 21, by Decreto-Ley 107/2025; in Ley 134, by Ley 186/2026; in Decreto 326, article 78, by Decreto 50/2021 and Decreto 149/2026; in Ley 118, articles 29, 30 and 31, by Decreto-Ley 128/2026; in Decreto 325, eighteen wordings, said below; in Resolución 33/2020, articles 9 and 10, by Resolución 11/2023; in Resolución 20/2015, article 2, by Resolución 1/2016; in Decreto-Ley 278, the first and second transitional provisions and the fourth special provision, by Decreto-Ley 284/2011; in Decretos-Leyes 278 and 298, the fifth special provision, in Decreto-Ley 306, the fourth, and in Decreto-Ley 312, the second, all by Decreto-Ley 340/2016; in Decreto-Ley 312, articles 1, 6, 11 and 60, in Decreto-Ley 80, articles 2 and 8, in Decreto-Ley 382, articles 3, 17 and 18, in Decreto-Ley 92, articles 1, 5 and 9, in Decreto-Ley 57, article 6, in Decreto-Ley 73, articles 1, 3, 6 and 11, and in Decreto-Ley 85, articles 1, 5, 10 and 13, all by Decreto-Ley 140/2026; in Decreto-Ley 13, article 18, by Decreto-Ley 58/2021; in Ley 144, article 6, by Decreto-Ley 61/2022; in Ley 157, articles 4 and 44, by Decreto-Ley 82/2023; in Ley 181, article 41, by Decreto-Ley 142/2026; and in Ley 105, by Decreto-Ley 36/2021, articles 18 and 32, and by Decreto-Ley 140/2026, articles 3, 4, 5, 7, 8, 11 and 93. Ley 62 has ten such wordings, said below. Ley 59, Decreto 283 and Ley 113 have the most, by the norms listed here:

- **Ley 59**: 50 wordings that a later norm prints whole, by Decretos-Leyes 273/2010, 289/2011, 14/2020 and 130/2026 and by Leyes 156/2022, 159/2022 and 185/2026; and 14 of provisions changed in part, by Decretos-Leyes 125/1991, 140/1993, 227/2002 and 358/2018 and by Ley 156/2022, taken from the Gazette’s updated text of 2022. The import’s description gives the provisions and the first day of each. [Import of Ley 59](https://github.com/lefttocodify/open-world-texts/pull/211)
- **Decreto 283**: by Decreto 25/2020, article 3 and Title III, from 1 January 2021; by Decreto 39/2021, articles 33 and 40; by Decreto 99/2023, article 195; and by Decreto 186/2026, articles 195, 216 and 217 and two new special provisions.
- **Ley 113**: by Decretos-Leyes 333/2015, 343/2016, 354/2018, 385/2019, 21/2020, 49/2021, 93/2024 and 107/2025, and by Leyes 181/2025 and 187/2026. The import’s description gives the articles and the first day of each. The first final provision of Decreto-Ley 93 also repeals Decretos-Leyes 354 and 49 whole, which changes no text or marker, because Decreto-Ley 93 itself replaces or ends every wording of theirs that still stood, and articles 66 and 235 stay repealed. [Import of Ley 113](https://github.com/lefttocodify/open-world-texts/pull/177)

[Cuba’s norms in the mirror](https://github.com/lefttocodify/open-world-texts/tree/ce5cb7ba5818d34b0cb330550ea5b87b589809f8/CU)

The issues that published Ley 70 and its Reglamento, Ley 72, Decreto-Ley 147, Ley 75, Ley 77, the Reglamento of 1996, Ley 82 and its Reglamento (Acuerdo 46), Ley 83, the Reglamento of Ley 83, Decreto-Ley 170, Ley 89, Decreto-Ley 195, Decretos-Leyes 217 and 224 and Decretos-Leyes 297 and 298 are scans, and the text layer of such a file is not the text. The mirror’s texts of these eighteen were read twice from the page images, by agents only, and their `tier` is `official-transcribed`. The fifth special provision of Decreto-Ley 298 is `official`, because it comes from a later issue with a text layer. The file of Decreto-Ley 312 has a text layer with lines missing, so nine of its texts were read from the images too and have that same tier: articles 8, 42, 48, 69, 83 and 86, the first transitional provision and the first and second final provisions. The snapshots of Ley 72, the Reglamento of 1996, Ley 82, Ley 83, the Reglamento of Ley 83, Decreto-Ley 195 and Decretos-Leyes 297 and 298 say `in-force`, but the norm entries give the true state, `repealed`. [Import of Ley 75](https://github.com/lefttocodify/open-world-texts/pull/179), [Import of Ley 72 and Decreto-Ley 248](https://github.com/lefttocodify/open-world-texts/pull/182), [Import of the Reglamento of 1996](https://github.com/lefttocodify/open-world-texts/pull/183), [Import of Ley 82 and Ley 83](https://github.com/lefttocodify/open-world-texts/pull/195), [Import of Decreto-Ley 195](https://github.com/lefttocodify/open-world-texts/pull/196), [Import of Ley 89](https://github.com/lefttocodify/open-world-texts/pull/198), [Import of Decretos-Leyes 297 and 298](https://github.com/lefttocodify/open-world-texts/pull/204), [Import of Decreto-Ley 312](https://github.com/lefttocodify/open-world-texts/pull/203), [Import of the Reglamento of Ley 83](https://github.com/lefttocodify/open-world-texts/pull/207), [Import of Decreto-Ley 217](https://github.com/lefttocodify/open-world-texts/pull/267), [Import of Ley 70 and Ley 77](https://github.com/lefttocodify/open-world-texts/pull/271), [Import of Decreto-Ley 147](https://github.com/lefttocodify/open-world-texts/pull/275), [Import of the Reglamento of Ley 82](https://github.com/lefttocodify/open-world-texts/pull/266), [Import of the Reglamento of Ley 70](https://github.com/lefttocodify/open-world-texts/pull/277), [Import of Decreto-Ley 170](https://github.com/lefttocodify/open-world-texts/pull/291)

**Some snapshots say `in-force` by a mistake of the import.** A snapshot’s status is that of the day in `retrieved`. In four norms, files retrieved after the end of the norm gave snapshots that say `in-force`: the 182 of Ley 72, the 114 of the Reglamento of 1996, the first 114 of Ley 157, which should say `spent`, and four of Ley 62, which are articles 43, 302 and 310 and the only special provision in their wordings of 25 August 1997. A snapshot never changes, so they stay as they are. The norm entries give the true state: `repealed`, and `spent` for Ley 157. For the other norms that have ended, a snapshot that says `in-force` or `not-yet-in-force` is right for the day on which its file was retrieved, and the norm entry gives the state now. [Import of Ley 157](https://github.com/lefttocodify/open-world-texts/pull/226)

A correction of errors in the Gaceta Oficial No. 10 Ordinaria of 16 February 1998 corrects articles 20, 24 and 45 and the first final provision of Ley 83. The mirror holds these four from that day, as the first print with the correction’s replacements put in. The Gazette printed no such text in one piece. From 1 January 1998 to 15 February 1998 they have a marker and no wording. [Import of Ley 82 and Ley 83](https://github.com/lefttocodify/open-world-texts/pull/195)

A correction of errors in the Gaceta Oficial No. 11 Ordinaria of 7 May 1991, on page 183, corrects articles 15, 21, 34, 80 and 81 of the Reglamento of Ley 70 in the same way. The mirror holds the five from that day, put together from the two publications. From 22 February to 6 May 1991 they have a marker and no wording. [Import of the Reglamento of Ley 70](https://github.com/lefttocodify/open-world-texts/pull/277)

In Decreto-Ley 224, the numbers of the articles that article 76 cites, «67, 68 y 69» of the decree-law and «72» of the Ley de la Defensa Nacional, are a reading of a very faint print. A cell whose answer turns on those numbers should say so in its notes. [Import of Decreto-Ley 224](https://github.com/lefttocodify/open-world-texts/pull/150), [Article 76 in the mirror](https://github.com/lefttocodify/open-world-texts/blob/8e5078aeaa92b99466fa323b44947ea844d1da59/CU/go-2001-o75-decreto-ley-224/articulo-76%402001-10-25.es.md)

Where a later norm changes or ends a provision and prints no whole wording of it, the mirror holds a marker, which gives no wording from that day. A cell cannot cite a marker. [Mirror’s contract on markers](https://github.com/lefttocodify/open-world-texts/blob/5f8ed08021604e52d723f095cb511f4d29a59d86/schemas/README.md#markers)

| Norm | Marked provisions | From | By |
| --- | --- | --- | --- |
| Decreto 358 | Article 16 | 23 June 1944 | Decreto 1815/1944, whose words were not found |
| Decreto 358 | All the others | 1 November 2026 | Ley 172, which repeals it |
| Constitution of 1976 | All | 10 April 2019 | The Constitution of 2019, which repeals it |
| Ley 4 | Articles 143 to 154, Book Three | 8 June 1984 | Decreto-Ley 81/1984, which puts one special provision in their place; see below |
| Ley 4 | Articles 1 to 59, 64 to 105, and the transitional and final provisions | 1 January 1991 | Ley 70/1990, which repeals the law |
| Reglamento of Ley 70 | Articles 15, 21, 34, 80 and 81, until their wording of 7 May 1991 | 22 February 1991 | The correction of errors of 1991 |
| Ley 4 | Articles 106 to 142, Book Two | 1 January 1998 | Ley 83, which repeals them |
| Decreto 26 | Articles 4, 8, 21, 23, 24, 26, 37, 40, 42, 44, 45, 47 to 50, 81, 92 to 94 and 119, until their wordings of 14 January 2013 | 31 July 1978 | The updated texts, which give only the wording after Decreto 305/2012 |
| Decreto 26 | Articles 5, 15, 18, 19, 28, 31, 32, 33, 35, 59, 86, 103, 107, 112, 113 and 114, until their wordings of 16 October 2012 | 31 July 1978 | No norm that was found; see below |
| Decreto 26 | Articles 22, 25, 51 to 58, 123 to 141, 150 and 151, the transitional provisions and the first final provision, for the whole time | 31 July 1978 | The updated texts, which give no wording of them; Decreto 305/2012 repeals them from 14 January 2013 |
| Decreto 26 | All the others | 1 November 2026 | Decreto 136, which repeals it |
| Ley 1312 | Articles 1, 2, 3, 9, 13, 14 and 15, until their wordings of 14 January 2013 | 23 November 1976 | The updated texts of 2012 and 2015, which give only the wording after Decreto-Ley 302/2012 |
| Ley 1312 | All | 1 November 2026 | Ley 171, which repeals it |
| Ley 21 | All | 30 April 1988 | Ley 62, which repeals it |
| Ley 59 | Articles 448 to 465 | 25 February 2009 | Decreto-Ley 263/2008, which repeals them |
| Ley 37 | Articles 1 to 132 and 166 to 197, the special provisions and the final one | 2 November 1992 | Ley 72, which repeals them |
| Ley 37 | Articles 133 to 165 | 23 September 1999 | Ley 89, by our reading; see below |
| Ley 51 | Article 62 | 27 September 2022 | Ley 156, which repeals it |
| Ley 51 | Article 59 | 3 January 2026 | Ley 175/2024, which repeals its item i), on the witnesses, and prints no wording |
| Ley 51 | All the others | 16 September 2026 | Ley 180, which repeals it |
| Ley 59 | Articles 60, 542, 543 and 544, and the first and third special provisions | 27 September 2022 | Ley 156, which repeals them |
| Ley 59 | Articles 444 to 447 | 27 December 2022 | Decreto-Ley 66/2022, which repeals them |
| Ley 59 | Article 484 | 3 January 2026 | Ley 175/2024, which repeals a part of it |
| Ley 59 | Articles 218 and 222 | 10 September 2026 | Decreto-Ley 130/2026, which prints only the third paragraph of each |
| Ley 59 | Articles 470 and 473 | 10 September 2026 | Decreto-Ley 130/2026, which repeals them |
| Ley 59 | Articles 150 to 155 | 18 September 2026 | Ley 185/2026, which repeals them |
| Ley 62 | 82 articles that were changed later, until the first wording held | 30 April 1988 | The updated text, which gives the last wording only |
| Ley 62 | Articles 8, 106 to 109, 117, 118, 122 and 123, for the whole time | 30 April 1988 | The updated text, which has lost words of article 8 and gives no wording of the other eight, repealed by Ley 93/2001 |
| Decreto-Ley 67 | Article 28 | 21 April 1994 | Decreto-Ley 147, whose article 18 is the new list of the central bodies |
| Ley 62 | Article 54, until its wording of 18 November 2019 | 15 March 1999 | Ley 87/1999 |
| Ley 62 | Article 346, until its wording of 19 December 2013 | 15 March 1999 | Ley 87/1999, which adds it |
| Ley 62 | All the others | 29 November 2022 | Ley 151, which repeals it |
| Ley 70 | All | 1 January 1998 | Ley 82, which repeals it |
| Reglamento of Ley 70 | All | 2 February 1998 | Acuerdo 46/1997, which repeals it |
| Ley 72 | Articles 26, 30, 105, 106, 109, 110 and 150 | 2 July 2007 | Decreto-Ley 248/2007, which changes them |
| Ley 72 | Articles 53 to 66, 148 and 149 | 2 July 2007 | Decreto-Ley 248/2007, which repeals them |
| Ley 72 | All the others | 13 July 2019 | Ley 127, which repeals it |
| Ley 77 | All | 28 June 2014 | Ley 118, which repeals it |
| Reglamento of 1996 | All | 16 January 2020 | Ley 131, which repeals it |
| Ley 82 | All | 1 January 2022 | Ley 140, which repeals it |
| Ley 83 | Articles 20, 24 and 45, and the first final provision, until their wording of 16 February 1998 | 1 January 1998 | The correction of errors of 1998 |
| Ley 83 | All | 10 May 2023 | Ley 160, which repeals it |
| Acuerdo 46 | Articles 23, 24 and 29 | 7 August 2000 | Acuerdo 152/2000 of the same council |
| Acuerdo 46 | Articles 7, 27 and 30 | 14 May 2010 | Acuerdo 26/2010; the articles may have changed earlier, see below |
| Acuerdo 46 | Article 26 | 25 October 2011 | Acuerdo 318/2011 |
| Acuerdo 46 | Article 63 | 6 November 2012 | Acuerdo 307/2012 |
| Acuerdo 46 | Article 28 | 19 February 2014 | Acuerdo 461/2013; the article may have changed earlier, see below |
| Acuerdo 46 | All the others | 19 January 2022 | Acuerdo 87/2022, which repeals it |
| Reglamento of Ley 83 | All | 10 May 2023 | Ley 160, which repeals it |
| Ley 89 | All | 23 December 2020 | Ley 135, which repeals it |
| Decreto-Ley 195 | All | 1 January 2022 | Ley 140, which repeals it |
| Decreto-Ley 196 | Articles 16, 36, 46 to 58, until their wordings of 1 September or 16 November 2007 | 15 April 2000 | The Gazette’s updated text of 2007, which gives the last wording only |
| Decreto-Ley 196 | The seventh special provision, until its wording of 20 November 2007 | 15 April 2000 | No norm that was found; see below |
| Decreto-Ley 196 | Articles 64, 69 and 70, until their wordings of 16 November 2007 | 1 September 2007 | Decreto-Ley 251/2007, whose two prints give them different words |
| Decreto-Ley 196 | All | 17 June 2021 | Decreto-Ley 13/2020, which repeals it |
| Decreto-Ley 197 | Articles 19, 20, 21, 24, 26, 27, 28 and 30, until their wordings of 2004 or 2007 | 15 April 2000 | The Gazette’s updated text of 2007, which gives the last wording only |
| Decreto-Ley 197 | The third and fourth special provisions, until their wordings of 20 November 2007 | 15 April 2000 | No norm that was found; see below |
| Decreto-Ley 67 | Articles 42 to 48 | 3 January 2008 | Decreto-Ley 257/2007, which repeals them as to the Consejos de Dirección; see below on article 42 |
| Decreto-Ley 147 | Article 17 | 6 March 2009 | Decreto-Ley 264/2009, which repeals a part of it |
| Decreto-Ley 67 | Articles 1 to 27, 38, 40 and 52 to 87, the first and second special provisions, and the transitional and final ones | 13 August 2010 | Decreto-Ley 272, which repeals them |
| Decreto-Ley 147 | The first to seventh final provisions | 13 August 2010 | Decreto-Ley 272, which repeals them |
| Decreto-Ley 147 | Article 3 | 25 March 2011 | Decreto-Ley 281/2011, which repeals it |
| Decreto-Ley 67 | Articles 31 and 32 | 21 May 2011 | Decreto-Ley 282/2011, which repeals them |
| Decreto-Ley 197 | All | 27 March 2023 | Decreto-Ley 67/2022, which repeals it |
| Decreto-Ley 217 | All | 1 October 2012 | Decreto-Ley 297/2012, which repeals it |
| Ley 97 | All | 1 February 2022 | Ley 146/2021, which repeals it |
| Decreto-Ley 248 | Articles 10 to 20 | 13 July 2019 | Ley 127, which repeals them |
| Decreto-Ley 247 | All | 1 October 2012 | Decreto-Ley 298/2012, which repeals it |
| Ley 105 | Article 7 | 18 June 2014 | Ley 116, the Labour Code of 2013 |
| Ley 105 | Articles 26, 39, 52 and 62 | 1 January 2021 | Decreto-Ley 18/2020, which suspends them for five years |
| Ley 105 | Article 37 | 25 September 2026 | Ley 189 |
| Decreto 283 | Article 61 | 18 June 2014 | Decreto 326 |
| Decreto 283 | Articles 76, 77, 111, 126, 165 and 194 | 1 January 2021 | Decreto 25/2020, which suspends them for a year |
| Decreto 283 | Article 195, until its wording of 4 January 2024 | 1 January 2021 | Decreto 25/2020, which suspends it for five years |
| Decreto 283 | Articles 296 to 303 | 1 January 2021 | Decreto 25/2020, whose new Title III ends at article 295 |
| Decreto 283 | Articles 45 to 53 | 7 May 2021 | Decreto 39/2021, which repeals them |
| Decreto 283 | Article 193 | 4 January 2024 | Decreto 99/2023 |
| Ley 107 | All | 30 May 2023 | Ley 158, which repeals it |
| Decreto-Ley 270 | All | 7 October 2013 | Decreto-Ley 312/2013, which repeals it |
| Decreto-Ley 272 | All | 22 January 2021 | Ley 134, which repeals it |
| Decreto-Ley 278 | Article 11 | 1 January 2021 | Decreto-Ley 19/2020, whose article 4 sets a new scale |
| Decreto-Ley 278 | Article 14 | 1 January 2021 | Decreto-Ley 19/2020, which suspends it for five years |
| Decreto-Ley 278 | All the others | 18 September 2021 | Decreto-Ley 48/2021, which repeals it |
| Decreto-Ley 297 | All | 3 December 2024 | Decreto-Ley 80/2023, which repeals it |
| Decreto-Ley 298 | Article 15 | 1 January 2021 | Decreto-Ley 19/2020, whose article 4 sets a new scale |
| Decreto-Ley 298 | Article 19 | 1 January 2021 | Decreto-Ley 19/2020, which suspends it for five years |
| Decreto-Ley 298 | Articles 29, 30, 36 to 42, 67, 69 and 70, and the fifth special provision | 14 December 2021 | Decreto-Ley 56, which ends the rules on the maternity benefit |
| Decreto-Ley 298 | All the others | 3 December 2024 | Decreto-Ley 80/2023, which repeals it |
| Decreto-Ley 306 | Article 17 | 1 January 2021 | Decreto-Ley 19/2020, whose article 4 sets a new scale |
| Decreto-Ley 306 | Article 20 | 1 January 2021 | Decreto-Ley 19/2020, which suspends it for five years |
| Decreto-Ley 306 | All the others | 18 September 2021 | Decreto-Ley 48/2021, which repeals it |
| Ley 113 | Annex 4, until its wording of 1 January 2021 | 16 October 2014 | Resolución 424/2014 |
| Ley 113 | Articles 329 and 331 | 3 November 2015 | Decreto-Ley 333/2015 |
| Ley 113 | Article 235 | 7 December 2018 | Decreto-Ley 354/2018, which repeals it |
| Ley 113 | Articles 23, 47, 59, 127, 137, 139, 151, 187, 188, 195, 221, 245, 274, 310, 323 and 353, and the ninth special provision | 1 January 2021 | Decreto-Ley 21/2020, which repeals them |
| Ley 113 | Annex 4 | 22 July 2021 | Resolución 300/2021 |
| Ley 113 | Articles 26 and 66 | 18 September 2021 | Decreto-Ley 49/2021 |
| Ley 113 | Articles 60 to 65, and the third special provision | 18 September 2024 | Decreto-Ley 93/2024, which repeals them |
| Ley 113 | Articles 158, 178, 322 and 352 | 1 January 2025 | Ley 174, which repeals them |
| Decreto-Ley 312 | Article 11, until its wording of 25 November 2026 | 1 January 2021 | Decreto-Ley 19/2020, whose article 4 sets a new scale |
| Decreto-Ley 312 | Article 12 | 1 January 2021 | Decreto-Ley 19/2020, which suspends it for five years |
| Decreto-Ley 312 | Articles 14 to 20, 45, 46, 65, 66, 67 and 85, and the second special provision | 14 December 2021 | Decreto-Ley 56, which ends the rules on the maternity benefit |
| Ley 116 | All | 25 September 2026 | Ley 189, which repeals it |
| Decreto 326 | Articles 84 and 85 | 10 February 2017 | Decreto-Ley 339/2016, which repeals them |
| Decreto 326 | Article 78, until its wording of 30 August 2021 | 30 August 2018 | Decreto 351/2018 |
| Decreto 326 | All the others | 25 September 2026 | Ley 189, which repeals it |
| Ley 118 | The fourth, fifth and sixth transitional provisions | 1 January 2021 | Their own term, the monetary unification that Decreto-Ley 17/2020 orders |
| Ley 118 | Article 25 | 3 September 2026 | Decreto-Ley 128/2026 |
| Ley 118 | Article 32 | 3 September 2026 | Decreto-Ley 128/2026, which repeals it |
| Decreto 325 | Article 4, until its wording of 9 July 2026, and articles 5, 11, 12, 24 and 25 | 1 September 2018 | Decreto 347/2018, which prints only parts of them, or repeals a part |
| Decreto 325 | Articles 21, 23, 27, 28, 31, 32, 38, 52 and 54 | 9 July 2026 | Decreto 153/2026, which repeals them or a part of them |
| Decreto 325 | Article 19 | 3 September 2026 | Decreto-Ley 128/2026, which repeals it |
| Resolución 16/2014 | All | 1 September 2018 | Resolución 14/2018, which repeals it |
| Resolución 14/2018 | All | 1 January 2021 | Resolución 33/2020, which repeals it |
| Resolución 33/2020 | All | 3 September 2026 | Resolución 56/2026, which repeals it |
| Resolución 42/2020 | All | 1 October 2021 | Resolución 78/2021, which repeals it |
| Resolución 20/2015 | All | 31 May 2021 | Resolución 61/2021, which was not found; this marker does not say that the resolution ended, see below |
| Resolución 348/2021 | All | 16 January 2024 | Resolución 307/2023, which repeals it |
| Resolución 350/2021 | All | 16 January 2024 | Resolución 306/2023, which repeals it |
| Ley 127 | The fourth transitional provision | 27 October 2021 | An agreement of the National Assembly |
| Ley 132 | Article 197 | 24 December 2020 | Ley 136 |
| Acuerdo 24 | All | 1 January 2022 | Its own term, the new law on the courts, by our reading |
| Ley 134 | Articles 9 and 14 | 9 November 2026 | Ley 186 |
| Ley 140 | Article 63 | 25 September 2026 | Ley 189 |
| Ley 141 | Article 609 | 27 September 2022 | Ley 156, which repeals its item 1 k) |
| Ley 141 | Article 635 | 28 October 2024 | Decreto-Ley 87/2024, which adds an apartado 3 |
| Resolución 25 | All | 1 January 2021 | Resolución 29, which repeals it |
| Resoluciones 11 and 30 of 2005 | All | 1 January 2021 | Resolución 29, which repeals them |
| Resolución 29 | All but items Primero, Cuarto and Sexto | 16 September 2021 | Resolución 73/2021 |
| Resolución 29 | Item Primero | 1 July 2026 | Resolución 14/2026 |
| Resolución 29 | Items Cuarto and Sexto | 1 July 2026 | Resolución 15/2026 |
| Resolución 15 | Items Primero, Segundo, Quinto and Decimosegundo and the first final provision, until their wordings of 28 July 2026 | 1 July 2026 | The corrected copy of the resolution |
| Decreto-Ley 352 | All | 1 November 2026 | Ley 172, which repeals it |
| Decreto-Ley 351 | Article 10 | 1 January 2021 | Decreto-Ley 19/2020, whose article 4 sets a new scale |
| Decreto-Ley 351 | Article 14 | 1 January 2021 | Decreto-Ley 19/2020, which suspends it for five years |
| Decreto-Ley 351 | All the others | 25 April 2021 | Decreto-Ley 5/2020, which repeals it |
| Decreto-Ley 382 | Article 17, until its wording of 25 November 2026 | 1 January 2021 | Decreto-Ley 19/2020, whose article 4 sets a new scale |
| Decreto-Ley 382 | Article 20 | 1 January 2021 | Decreto-Ley 19/2020, which suspends it for five years |
| Decreto-Ley 5 | Article 10, for the whole time | 25 April 2021 | Decreto-Ley 19/2020, whose article 4 sets a new scale |
| Decreto-Ley 5 | All the others | 3 December 2024 | Decreto-Ley 80/2023, which repeals it |
| Decreto-Ley 48 | All | 18 September 2024 | Decreto-Ley 92/2024, which repeals it |
| Decreto-Ley 13 | Articles 27 and 28 | 15 January 2024 | Decreto Presidencial 711/2023, which gives the code of ethics that they name another name |
| Decreto-Ley 65 | All | 18 September 2024 | Decreto-Ley 92/2024, which repeals it |
| Decreto-Ley 67 | Article 4 | 25 September 2026 | Ley 189, which repeals it |
| Ley 114 | All | 1 January 2014 | Its own term, the year 2013 |
| Ley 117 | Article 80 | 1 January 2014 | Decreto-Ley 326/2014, which changes it from that day and prints no wording |
| Ley 117 | All the others | 1 January 2015 | Its own term, the year 2014 |
| Ley 119 | All | 1 January 2016 | Its own term, the year 2015 |
| Ley 120 | All | 1 January 2017 | Its own term, the year 2016 |
| Resolución 249 | Articles 5 to 23 | 22 September 2021 | Resolución 362/2021, which repeals them |
| Resolución 249 | Article 152, after its wording of 27 February 2020 | 15 November 2023 | Resolución 586/2023, which gives a new wording; the Gazette’s file of its issue was not found |
| Resolución 249 | Article 121, after its wordings of 15 May 2020 and 27 September 2022 | 15 December 2025 | Resolución 285/2025, which gives a new wording; the Gazette’s file of its issue was not found |
| Resolución 249 | All the others | 16 September 2026 | Resolución 61/2026, which repeals it |
| Ley 122 | All | 1 January 2018 | Its own term, the year 2017 |
| Ley 125 | All | 1 January 2019 | Its own term, the year 2018 |
| Ley 126 | All | 1 January 2020 | Its own term, the year 2019 |
| Ley 130 | Article 77 | 10 December 2020 | Decreto-Ley 24/2020, which repeals it |
| Ley 130 | All the others | 1 January 2021 | Its own term, the year 2020 |
| Decreto-Ley 67 | Articles 49 to 51 | 5 March 2021 | Decreto-Ley 28/2021, which repeals them |
| Ley 137 | All | 1 January 2022 | Its own term, the year 2021 |
| Ley 144 | All | 1 January 2023 | Its own term, the year 2022 |
| Ley 157 | All | 1 January 2024 | Its own term, the year 2023 |
| Ley 164 | All | 1 January 2025 | Its own term, the year 2024 |
| Ley 174 | All | 1 January 2026 | Its own term, the year 2025 |
| Decreto-Ley 67 | Articles 29, 30, 33 to 37, 39 and 41 | 9 November 2026 | Ley 186, which repeals the decree-law «en lo que corresponda»; see below |
| Decreto-Ley 147 | All the others | 9 November 2026 | Ley 186, which repeals it |
| Ley 181 | Article 3 | 24 November 2026 | Decreto-Ley 142/2026, which prints only its first paragraph |

**Ley 37/1982 ends in two steps, and the second is our reading.**

- **2 November 1992.** Ley 72 repeals the law, except chapters I to VII of its Título VII, articles 133 to 165, on how deputies and delegates leave office. It keeps those «hasta tanto se dicte la nueva disposición jurídica que regule esta cuestión».
- **23 September 1999.** No provision says that this is the day when the seven chapters end. A recital of Ley 89/1999 names the seven, and says that «resulta necesario establecer una nueva regulación que sustituya la existente para la revocación del mandato de los elegidos a los órganos del Poder Popular». So the condition is met for the whole block on the first day of Ley 89. The recital is on page 1005 of the Gazette No. 62 Ordinaria of 23 September 1999, page 6 of the file `00eec764aa084e30cdba658926404d4360075d97460eb5026025bc4bf6120265`. The mirror’s text of Ley 89 starts at article 1 and does not have it.
- **The reading not taken is for article 133 alone**, on leaving office in general: until 12 July 2019, when Ley 72 ended. For it: the articles of Ley 89 cover recall only, and none repeals article 133 by name. A cell that turns on article 133 after 22 September 1999 should say so in its notes.
- **From 13 July to 1 November 1992 the Constitution says otherwise.** As reformed, it has the voters elect the deputies and the delegates to the provincial assemblies, while Ley 37 has the municipal assemblies elect them. The mirror holds both.
- **Later changes were not looked for in every year.** Ley 55 is the only one found. [Import of Ley 37](https://github.com/lefttocodify/open-world-texts/pull/260)

**Ley 4/1977 ends in three steps.**

- **8 June 1984, Book Three, on lawyers.** The third special provision of Decreto-Ley 81/1984 repeals it. That text was read in two copies outside the Gazette. The day comes from an index of the Unión Nacional de Juristas, which gives No. 12 Extraordinaria of 8 June 1984; its masthead was not seen.
- **The Disposición Especial Única is not held.** Decreto-Ley 81 puts it in the place of Book Three. It is on the Unión Nacional de Juristas de Cuba, and was in force from 8 June 1984 to 31 December 1990. The import’s description quotes it from the two copies.
- **1 January 1991, Book One and the transitional and final provisions.** Ley 70/1990, de los Tribunales Populares, repeals the law, and its second transitional provision keeps Book Two for the Fiscalía. The mirror holds Ley 70 from the Gazette’s own issue. The import of Ley 4 read it on the Assembly’s page of it, a file with the SHA-256 `1d600e1de9adb9f42cfa87545734264212d2c7dee4b80aea65b24e5cf2a4970c`, which is named here and not opened.
- **1 January 1998, Book Two, on the Fiscalía.** Ley 83 repeals it. From 1991 to 1997 Book Two still refers to articles 66, 70, 87 and 91 of Book One, which had ended.
- **Decreto-Ley 58 of 16 August 1982 is not held.** It let judges be elected «por un nuevo período» without the requirements of Ley 4, by the *Boletín del Tribunal Supremo Popular* of 1982. Its text was not found, and articles 66 and 67 have no marker for it.
- **Changes to Ley 4 were not looked for in every year.** The second halves of 1979 and 1980, and the years 1986 to 1990, were not covered. [Import of Ley 4](https://github.com/lefttocodify/open-world-texts/pull/261)

**Two pairs of norms rule the civil registry**: Ley 51 and its regulation, Resolución 249/2015, until 15 September 2026; and Ley 180 and its regulation, Resolución 61/2026, from 16 September 2026.

- **16 September 2026 is not a count.** Ley 180 is in force «dentro de los ciento ochenta (180) días naturales, contados a partir de su publicación», on 16 March 2026, and Resolución 61 «a partir de los ciento ochenta días de su publicación», in the same issue. The Ministerio de Justicia names 16 September 2026 as the first day of the law, and the mirror takes that day for both. **The reading not taken is 12 September 2026**, the 180th day after the publication. The end of Ley 51 and that of Resolución 249 rest on the same day. A cell whose answer turns on the days from 12 to 15 September 2026 should say so in its notes. [Page of the ministry](https://www.minjus.gob.cu/es/noticias/la-persona-como-centro-de-cada-acto-registral), [Import of Ley 180](https://github.com/lefttocodify/open-world-texts/pull/257)
- **Annex IV of Resolución 61 is not held.** It puts each register in a class, with the days for its services. The issue prints it twice, on page 1307 by a slip of the press and on pages 1308 to 1316 whole, so by the rule on ids neither print has one. [Import of Resolución 61](https://github.com/lefttocodify/open-world-texts/pull/258)
- **The regulation before Resolución 249 is not held.** It is Resolución 157 of the Ministerio de Justicia, of 25 December 1985, in the Gazette’s No. 18 Extraordinaria of that day, page 97. No text of it was found. So for the days before 4 January 2016 a cell has the law alone.
- **Later norms give thirteen articles of Resolución 249 a new wording:** Resolución 115/2020, articles 152, 154 and 155; Resolución 218/2020, article 121; Resolución 325/2020, article 141, from 1 September 2020; Ley 156/2022, articles 96, 113 to 116 and 121; Resolución 492/2022, article 24; and Resolución 284/2025, articles 140 and 147, from 9 August 2025. Resoluciones 586/2023 and 285/2025 change articles 152 and 121 again, and the mirror has a marker from each of those days. [Import of Resolución 249](https://github.com/lefttocodify/open-world-texts/pull/259)
- **Article 96 of Resolución 249, on the order of the surnames, is put together from 27 September 2022.** Ley 156 prints its first paragraph only and keeps the rest. No publication prints the two in one piece.
- **A rule on surnames stands outside article 96.** The eighth clause of Resolución 492/2022, `GOC-2022-920-EX58`, says that without an agreement of the parents the registrar draws lots for the order. The mirror does not hold that resolution. The same is so of the rules on births registered in hospitals, in Resolución 119/2020, `GOC-2020-176-EX12`.
- **Ley 51 changes another law.** Its sixth special provision gives new wordings of the second paragraph of article 2 and of articles 22 and 78 of Ley 1289/1975, the Código de la Familia, which the mirror does not hold.
- **The changes to Ley 51 before 2013 were looked for on the web only.** Decreto-Ley 154/1994, on divorce before a notary, was not read, because no text of it was found.

**The mirror holds the State’s budget laws for every year from 2013 to 2026.** Each is in force for its own year only. But some of their articles settle the tax on the income of the year before, so a cell should also read the law of the next year. For 2013 to 2021:

- **Two decree-laws gave new wordings of a budget law after its year had ended.** The Gazette published them late and they state no first day, so the mirror does not hold their wordings. The mirror’s cut entry names each beside the marker that ends the article. A cell on one of these articles must name the decree-law too.

  | Law | Articles | Decree-law | Published | What it changes |
  | --- | --- | --- | --- | --- |
  | Ley 126, for 2019 | 4 and 54 | Decreto-Ley 1/2019, `GOC-2020-120-O12` | 13 February 2020 | The deficit, to 7 029.2 million pesos, and the ceiling of the public debt, to 10 963.4 million |
  | Ley 122, for 2017 | 8, apartado 2 | Decreto-Ley 346/2017, `GOC-2018-108-O6` | 20 March 2018 | The Consejo de Ministros may back spending of the budgeted activity with income above the plan |

- **Article 80 of Ley 117 has no wording**, only a marker from 1 January 2014. Decreto-Ley 326/2014, in No. 5 Ordinaria of 13 February 2015, adds the municipio especial Isla de la Juventud to its apartado 1, on the Contribución Territorial para el Desarrollo Local, for operations since 1 January 2014. It prints no wording. The marker’s remark in the cut entry says where the first wording is printed.
- **Article 26 of Ley 120 is put together from 25 August 2016.** Apartado 1 is the one that Ley 121/2016 prints, and apartado 2 is the one before it. No publication prints the two in one piece.
- **In Ley 114 the heads of the tables are pictures in the file.** They were read on the page images, by agents only.
- The issues of each law’s own year were searched for changes in a news site’s copies, and a few issues were not found there. The description of each import names them. [Import of Ley 137](https://github.com/lefttocodify/open-world-texts/pull/241), [Import of Ley 130](https://github.com/lefttocodify/open-world-texts/pull/243), [Import of Ley 126](https://github.com/lefttocodify/open-world-texts/pull/244), [Import of Ley 125](https://github.com/lefttocodify/open-world-texts/pull/245), [Import of Ley 122](https://github.com/lefttocodify/open-world-texts/pull/246), [Import of Ley 120](https://github.com/lefttocodify/open-world-texts/pull/247), [Import of Ley 119](https://github.com/lefttocodify/open-world-texts/pull/248), [Import of Ley 117](https://github.com/lefttocodify/open-world-texts/pull/249), [Import of Ley 114](https://github.com/lefttocodify/open-world-texts/pull/250)

**The Constitution of 1976 is held from 13 July 1992 to 9 April 2019, and its ids follow the numbers of 1976.** So an id is often not the number that a reader knows. `articulo-8` is article 9 of the print in use since 1992, and article 8 of that print is `articulo-8-de-1992`. A cell that cites this Constitution should find the id in the table and give the printed number in its text. [Import of the Constitution of 1976](https://github.com/lefttocodify/open-world-texts/pull/236)

| Number of 1976, the id | Number printed since 1992 |
| --- | --- |
| 1 | 1 |
| 2 | 4 |
| 3 | 2 |
| 4 | 3 |
| 5 to 7 | the same |
| 8, 9 and 10 | 9, 10 and 11 |
| 11 | repealed |
| 12 to 18 | the same |
| 19 | repealed |
| 20 to 23 | 19 to 22, one less |
| 24 to 33 | the same |
| 34 to 65 | 35 to 66, one more |
| 66 to 98 | 68 to 100, two more |
| 99 | repealed |
| 100 | 102 |
| 101, 102 and 103 | 103, held as `articulo-103` |
| 104 | 104, with wholly new words |
| 105 and 106 | repealed |
| 107 to 113 | the same |
| 114 to 120 | repealed |
| 121 and 122 | 120 and 121 |
| 123 and 124 | repealed |
| 125 to 138 | 122 to 135, three less |
| 139 | repealed |
| 140 and 141 | 136 and 137 |

Articles 8, 23, 34, 67, 101, 105, 106 and 114 to 119 of the print were added in 1992, and their ids are `articulo-<number>-de-1992`. The special provision was added in 2002, as `disposicion-especial`.

- **No day before 13 July 1992 is held, and no marker says so.** A marker needs a provision’s own first day. The Ley de Tránsito Constitucional of 1976 put some articles in force on 24 February 1976 and the others on later days that it does not name.
- **The local administrations need care.** The reform law of 1992 keeps the old articles 109, 114 to 117 and 120 in force until the new local administrations of the new articles 103 and 118 are constituted, and names no day for that. The mirror does not hold those old wordings. A cell on the local bodies of government must not rest on article 109, or on 103 and 114 to 119 as printed since 1992, for the first time after 13 July 1992 without dealing with that rule.
- **The reform of 1978 is not in the mirror.** The Ley de Reforma Constitucional of 28 June 1978, in Gazette No. 18 of 29 June 1978, changed only article 10 a), for the name Isla de la Juventud. It has no number, and the page where it begins is not known.
- **Two places where the print of 1992 differs by a word.** Article 15 a) is held as «o cooperativas», where both prints of 1992 have «o a cooperativas», and article 105 h) as «no corresponda», where both have «no correspondan». The held words are those of the official print of 2003. The first final provision of the reform law orders one official text of the whole, which supports it.
- **Two places where the print of 2003 differs from the reform of 2002.** Article 137 and the special provision are held in the words of the reform, No. 10 Extraordinaria of 16 July 2002. The print of 2003 has «como se dispone en el Artículo 11» for «como lo dispone el Artículo 11», and «Lo que fue aprobado por unanimidad de los presentes, mediante» for «Todo lo cual fue aprobado por unanimidad, mediante».
- **Only the first page of the issue of 1976 was seen**, the Edición Especial No. 2 of 24 February 1976, which gives the identifier.

**Decreto 26, the regulation of Ley 1312, is held from texts that the Gazette brought up to date**, in No. 44 Ordinaria of 16 October 2012 and No. 41 Extraordinaria of 18 December 2015, and from the first prints of the four decretos that changed it. Only the 33 wordings that those decretos print give `first_published`. [Import of Decreto 26](https://github.com/lefttocodify/open-world-texts/pull/240)

- **The edition of 2015 is not the last wording.** Decreto 339/2017 changes articles 23 and 44 from 1 January 2018, and Decreto 91/2023 articles 4, 24, 27 and 39 from 1 July 2023. From 1 January 2018 article 44 no longer asks the emigrated for a passport «debidamente habilitado».
- **A missing mark is weaker evidence here than in Ley 1312.** The editors of 2012 put later names of bodies and places into articles and marked nothing, and no norm that orders it was found. Articles 5, 59, 86, 103, 107 and 113 name bodies that did not exist in 1978. Articles 15, 18, 19, 28, 31, 32, 33, 35, 112 and 114 are in strong doubt. These sixteen have a marker from 31 July 1978, and their wording from 16 October 2012, the day of the first official print that gives it. **That is not a day of effect**, and a cell that rests on it should say so. The other articles without a mark are held from 31 July 1978, and a silent change in them that left no such trace would be missed.
- **Decreto 330/2015 states no first day.** Its wordings, and the name «Dirección de Identificación, Inmigración y Extranjería», which its third final provision puts into the other articles, are held from its publication, 27 August 2015. A cell must not cite that as a stated day.
- **From 10 April to 12 July 2019**, the days that `civic.voting-exclusions` asks about, these are the versions to cite. The day in the version of articles 1, 40, 49 and 50 is not one that a norm states.

  | Article | Version |
  | --- | --- |
  | 1, 40, 49, 50 | `2015-08-27` |
  | 44 | `2018-01-01`, not the wording in the edition of 2015 |
  | 47, 48 | `2013-01-14` |

- **Article 40** has a last paragraph on parents and children. Decreto 305 prints it without a letter, and the edition of 2015 as item «c)». Each version is held as its source prints it.
- **The issue of 1978 was not found.** The Supreme Court’s bulletin of July to December 1978 names it: «G.O. Núm. 25 de 31-7-78», with no mark, in a list that marks the issues that are not ordinary. [Page 447 of the bulletin](https://ufdcimages.uflib.ufl.edu/AA/00/02/62/35/00006/00449.jpg)
- **The 62 wordings from the issue of 2012** were read from page images, by agents only, and are `official-transcribed`. The snapshots say `in-force`, as on the days of the captures, and the norm entry gives the true state, `repealed`.

**Decretos-Leyes 344, 40 and 27 each set a special scheme of social security**, for the military, for the members of the Ministry of the Interior and for athletes. The mirror has nothing on the first two schemes before 17 January 2017 and 1 August 2021: the decree-laws that they replace, 101 and 102 of 1988, were not found. Nor does it hold Decreto-Ley 222 of 2001, or the regulations of the 344 and the 40. The issues of 2017 to 2020 were not all searched for a change to the 344, but its updated edition of August 2025 marks only the four articles that Decreto-Ley 105 changed. [Import of four decree-laws on social security](https://github.com/lefttocodify/open-world-texts/pull/239)

**Ley 21, the Código Penal before Ley 62, has no list of later changes at the Gazette.** The only later norm found in its field is Decreto-Ley 28, in force from 1 November 1979 like the law itself. Its text was not found. Two summaries of 1980 and a judgment say that it adds offences on forged ration documents, and none of them mentions a change to the code. Ley 62, which repeals it, dates it 27 November 1979, and the other sources 27 October. The 409 texts say `repealed`, because the page was captured in 2018. [Import of Ley 21](https://github.com/lefttocodify/open-world-texts/pull/234)

**Ley 1312 is held from two texts that the Gazette brought up to date**, in No. 44 Ordinaria of 16 October 2012 and No. 41 Extraordinaria of 18 December 2015, and from the first prints of the two decree-laws that changed it. Only the wordings that the decree-laws print give `first_published`. [Import of Ley 1312](https://github.com/lefttocodify/open-world-texts/pull/235)

- **The issue of 1976 was not found, and nobody saw its masthead.** The Supreme Court’s bulletin of 1976 names it: «G.O.Núm. 19, de 24-9-76». The same list marks another issue as «(Extraordinaria)», so an issue without a mark is ordinary. A printed index of the Gazette confirms the number and the day and gives pages 257 to 259. They fit the page count of the ordinary issues of 1976: No. 17 ends on page 240 and No. 23 starts on page 281, while the extraordinary issues count their own pages. [Page 506 of the bulletin](https://ufdcimages.uflib.ufl.edu/AA/00/02/62/35/00003/00508.jpg), [Page 504](https://ufdcimages.uflib.ufl.edu/AA/00/02/62/35/00003/00506.jpg), [Index, page 21](https://ufdcimages.uflib.ufl.edu/AA/00/06/13/18/00001/00037.jpg), [Index, page 22](https://ufdcimages.uflib.ufl.edu/AA/00/06/13/18/00001/00038.jpg)
- **Articles 4, 5, 7 and 12 before 17 June 2015** have the wording of the edition of 2012, held from 23 November 1976. That edition marks every article that Decreto-Ley 302 changed or added, and leaves these four unmarked. A change before 2012 that its editors did not note would be missed. The same is true of the provisions held in one wording for the whole time.
- **Items 23 i) and 25 i)** begin «Incumpla» in Decreto-Ley 302 and «No cumpla» in the edition of 2015. No norm behind that change was found, and the mirror holds the decree-law’s words.
- **The fourteen wordings from the issue of 2012** were read from page images, by agents only, and are `official-transcribed`.
- **The snapshots say `in-force`**, as on the days of the captures, from 2021 to 2024. The norm entry gives the true state, `repealed`.

The Gazette’s issue that first published Ley 59 was not found. The mirror’s identifier and publication day of the code rest on the Gazette’s updated text of 2022, which names No. 9 Extraordinaria of 15 October 1987. The Gazette’s record of the law is not a full list of its changes: five of the fourteen changing norms were found elsewhere, which are Decretos-Leyes 125/1991, 140/1993, 358/2018 and 130/2026, and Ley 185/2026. So there may be others. **The two changes of 2026 were read in Legalis’s copies only**, since the Gazette’s own files were not found. The mirror takes from them the wordings of articles 208, 215 and 467, which they print whole, as `secondary`. [Wordings of 2026 of Ley 59 and Ley 181](https://github.com/lefttocodify/open-world-texts/pull/222). The updated text has lost article 52, and the last paragraph of articles 396 and 524, which the mirror holds whole. [Import of Ley 59](https://github.com/lefttocodify/open-world-texts/pull/211)

**Ley 62, the Código Penal that Ley 151 replaced, is held from a text that the Gazette brought up to date to 20 February 2020**, and not from its first publication. That text is `official`, and its snapshots do not give `first_published`. It gives one wording of each provision:

- A provision that nothing changed has that wording from 30 April 1988, the day that the third final provision states.
- A provision that was changed has a marker from its own first day, and that wording from the day of its last change. Ten wordings from between the two come from the issues of 1994, 1997 and 2013 that print the provision whole. The nine that are scans were read from the page images, by agents only, and are `official-transcribed`.
- Every provision ends on 29 November 2022. The snapshots say `in-force`, as on the day of the capture, and the norm entry gives the true state, `repealed`.

The issue that first published the code was not found, and nobody saw its masthead. The updated text names it as a special issue, No. 3 of 30 December 1989. The year is a slip, because the same text dates the law 29 December 1987 and puts it in force in 1988. That the issue is an «Edición Especial», the `es3` of the mirror’s identifier, is an inference: the Gazette’s other special series had its own No. 3 in January 1987. The Gazette’s record of the law names no issue.

The issue of Ley 87/1999 was not found either. The mirror takes its day, 15 March 1999, from the updated text and from the Gazette’s correction of that law, and its changes were compared in an unofficial copy only. Articles 132, 272 and 309 differ in a few words from an older, unofficial edition, though no changing norm read touches them. No change was found between 20 February 2020 and 28 November 2022, but not every issue of those years was read. [Import of Ley 62](https://github.com/lefttocodify/open-world-texts/pull/220)

**Decretos-Leyes 196 and 197 are held from texts that the Gazette brought up to date in 2007**, in No. 54 Extraordinaria of 20 November 2007, and not from their first print. They are `official`, and their snapshots do not give `first_published`. A provision that nothing changed is held from 15 April 2000. A changed one has a marker until the day of its last wording. Three special provisions, the seventh of Decreto-Ley 196 and the third and fourth of Decreto-Ley 197, have other words in the print of 1999, and no norm that was read changes them. The mirror holds their updated wording from 20 November 2007, the first day on which an official text prints it. **That is not a stated day of effect**, and a cell that rests on it should say so in its notes. [Import of Decretos-Leyes 196 and 197](https://github.com/lefttocodify/open-world-texts/pull/227)

Decreto-Ley 67 has two numbers in print. The mirror uses `GOC-2022-1166-O133`, which the Gazette’s record and the later file of the issue give. By the request for the import, an earlier file gives `GOC-2022-1165-O133`. [Import of the rules on cuadros](https://github.com/lefttocodify/open-world-texts/pull/230)

No list of later changes to Ley 54 exists at the Gazette, which has no record of the law. None was found in a search of the issues at hand, the mirror and the web on 24 December 2026, and the Gazette’s yearly indexes from 1987 on were not read. Its regulation, Resolución 53/1986, is not in the mirror. [Import of Ley 54](https://github.com/lefttocodify/open-world-texts/pull/213)

Articles 26, 30, 105, 106, 109, 110 and 150 of Ley 72 stayed in force as changed until 12 July 2019, but the mirror holds no wording of them after 1 July 2007. Decreto-Ley 248, which it holds, says what was repealed or replaced in each, and a cell can cite those words. [Import of Ley 72 and Decreto-Ley 248](https://github.com/lefttocodify/open-world-texts/pull/182)

Ley 110 is in force from 2 September 2010, its publication, as its second final provision says. Its first transitory provision puts the new division fully in force later, on a day that it does not name: «una vez que queden instaurados los órganos provinciales del Poder Popular» in Mayabeque and Artemisa, and once the territories that it moves are reordered. Until then the earlier local bodies stay in office. A cell on which provinces and municipalities existed after 2 September 2010 should read that provision too, and should not take that day as the first of the new division. The mirror does not hold Ley 1304/1976, whose articles Ley 110 rewrites. [Import of Ley 110](https://github.com/lefttocodify/open-world-texts/pull/201)

Ley 160 repeals the Reglamento of Ley 83 by name, from its own first day, 10 May 2023. Its own Reglamento, Decreto Presidencial 679, is in force from its publication, 19 October 2023. So no regulation of the prosecution service is held as in force from 10 May to 18 October 2023. [Import of Decreto Presidencial 679](https://github.com/lefttocodify/open-world-texts/pull/218)

Acuerdo 24 gives the provincial councils the election and the removal of the judges of the provincial and municipal courts «hasta tanto se emita la nueva Ley de los Tribunales Populares». **Its end on 1 January 2022 is our reading, not a statement of the publisher.** No text that was found names the Acuerdo as ended. The day is the first of Ley 140, the law that the Acuerdo waits for. The readings not taken are 28 October 2021, the date of Ley 140, and 7 December 2021, its publication: the Acuerdo’s third recital expects the solution from the «puesta en vigor» of the new law, and Ley 82 was in force until 31 December 2021. A cell whose answer turns on that end should say so in its notes. The Acuerdo is dated 20 February 2020 and is held from its publication, so it gives no answer for the days before 25 March 2020. [Import of Acuerdo 24](https://github.com/lefttocodify/open-world-texts/pull/206)

**Ley 70/1990 is the law on the courts from 1 January 1991 to 31 December 1997,** between Ley 4 and Ley 82. It is held whole, from a scan. [Import of Ley 70](https://github.com/lefttocodify/open-world-texts/pull/271)

- **Its first transitional provision runs from 24 July 1990,** the law’s publication, because the third final provision takes it out of the law’s first day. It extends the mandates of the lay judges then in office: to 26 January 1993 in the Tribunal Supremo Popular, and to 23 February of that year in the provincial and municipal courts.
- **Some judges elected under it stayed on.** The second final provision of Ley 82 keeps the lay judges and the «jueces profesionales suplentes no permanentes» for what is left of their mandate, «según lo establecido al efecto por la precitada Ley». The mandate is in article 47. The mirror ends Ley 70 on 1 January 1998 all the same.
- **Four articles are held as first printed, though the Gazette corrected them.** The correction of errors of 7 May 1991 named above corrects them too, and the mirror does not hold the corrected words. A cell that cites one of the four should give the correction in its notes. [Capture of the issue](https://web.archive.org/web/20210828054346/https://www.gacetaoficial.gob.cu/sites/default/files/GO_O_011_1991.rar), SHA-256 of the file `220a9d0ac4825d5ecdd010903850dac5e8ea0b06d908fe39759de288175c81e9`

  | Article | Held | What the correction says |
  | --- | --- | --- |
  | 13.1 | «Los tribunales auxiliarse mutuamente» | «agregar DEBEN entre las palabras tribunales y auxiliarse» |
  | 23.1 ch) | «dirigir al secretariado de la sala» | «sustituir Secretariado por Secretario» |
  | 30 k) | «el apartado 1, inciso c) del artículo 35» | «sustituir apartado 1 por apartado 2» |
  | 49.2 | «el apartado 4 del artículo 8» | «sustituir apartado 4 por apartado 6» |

- **It leaves the military courts to a law of their own,** in article 11.3. The mirror holds no such law for a day before 9 May 2003, when Ley 97 begins.
- **Later changes.** None was found before the repeal, in Ley 82 or in the mirror. The Gazette’s own record of the law could not be opened.

**The courts have had three regulations since 1991,** all approved by the Consejo de Gobierno of the Tribunal Supremo Popular: Acuerdo 5/1991 for Ley 70, Acuerdo 46/1997 for Ley 82, and Acuerdo 87/2022 for Ley 140. [Import of Acuerdo 87](https://github.com/lefttocodify/open-world-texts/pull/263), [Import of Acuerdo 46](https://github.com/lefttocodify/open-world-texts/pull/266), [Import of Acuerdo 5](https://github.com/lefttocodify/open-world-texts/pull/277)

- **January 1998 is open.** The fifth final provision of Ley 82 repeals Ley 70 and «cuantas disposiciones se opongan a lo establecido en la presente Ley», from 1 January 1998. It does not name the regulation of Ley 70. The first final provision of Acuerdo 46 does, and Acuerdo 46 is held from its publication, 2 February 1998. So the mirror ends Acuerdo 5 on that day. Whether it had already fallen with Ley 70 is not settled, and no text that was found settles it. A cell that cites Acuerdo 5 for a day from 1 January to 1 February 1998 should say so in its notes.
- **From 1 January to 21 February 1991 the law is Ley 70 and its regulation is not yet published.** The second final provision of Acuerdo 5 repeals the regulation before it, Acuerdo 168 of 5 May 1978, and Acuerdo 12 of 28 April 1983, which had changed that one. The mirror holds neither.
- **Acuerdo 5 states no first day.** Its first final provision only speaks of «un año de su vigencia». It is held from its publication, 22 February 1991.
- **The issue prints Acuerdo 5 under its title alone,** «Reglamento de los Tribunales Populares». The number 5 and the date are in the certificate after the final provisions. So its id has the page, and no number.
- **Acuerdo 87 was in force before it was published.** Its eighth final provision puts it in force from its approval, and its opening gives the day of the session, 19 January 2022. The Gazette published it on 27 January 2022. The mirror holds it from the 19th. A cell whose answer turns on the days from 19 to 26 January should say so in its notes.
- **From 1 to 18 January 2022 the law is Ley 140 and the regulation is still the one of Ley 82.** The first final provision of Acuerdo 87 repeals Acuerdo 46, and Acuerdo 87 is in force from 19 January.
- **Acuerdo 46 goes on for what was begun under it.** The first transitional provision of Acuerdo 87 keeps it, with Ley 82, for the disciplinary proceedings and the revocations begun under them, to their end, except for the guarantees of defence. The mirror ends it on 19 January 2022 all the same.
- **The issue prints Acuerdo 46 under its title alone,** «Reglamento de la Ley de los Tribunales Populares», with no number and no date. Both come from the recital of Acuerdo 87, which dates it 24 December 1997. So its id has the page, and no number.
- **Nine of its articles changed before 2022,** as the table of markers above says, and their later wordings are not held. For articles 7, 27, 28 and 30 the marker may come too late: the agreements of 2010 and 2014 change a paragraph and articles that the regulation of 1998 does not have, so an act that was not found had added them. A cell that cites one of the four for a day before its marker should say so in its notes.
- **Where changes were looked for.** For Acuerdo 5, only in a web search, which found none: the issues of 1991 to 1998 were not searched as text. For Acuerdo 46, in the text of the issues from 2013 on. The issues of 1998 to 2012 were not searched as text: for those years there are only the Gazette’s archived records of the court’s agreements and the issues that they name. For Acuerdo 87, in the text of the issues from January 2022 to 24 November 2026, where none was found. No. 1 Ordinaria of 2022 was not searched, because no copy of it was at hand.
- **The text of Acuerdo 46 is typed from the page images.** One letter does not show on the page: in article 93, item 2, «desempeñen» follows the court’s own typed copy, and the page allows «desempeñan» too.

Ley 97/2002 is the law on the military courts from 9 May 2003 to 31 January 2022. The eighth final provision of Ley 146/2021 repeals it. The regulation of Ley 97, Acuerdo 310 of 23 October 2003, is not held. No change to Ley 97 was found: the text of the issues from 2013 to 2022 was searched, and for 2003 to 2012 only the Gazette’s archived record of the law, which lists none. [Import of Ley 97](https://github.com/lefttocodify/open-world-texts/pull/269)

**Ley 146/2021 is the law on the military courts from 1 February 2022,** and Acuerdo 426/2022 of the same council as above is its regulation from 13 June 2022. [Import of both](https://github.com/lefttocodify/open-world-texts/pull/270)

- **The first day of Ley 146** comes from its ninth final provision, «entra en vigor con su publicación». The fourth and fifth final provisions speak of a «periodo de vacancia» of the law, but it names no other first day.
- **From 1 February to 12 June 2022 the law has no regulation of its own in force.** The first final provision of Acuerdo 426 repeals the regulation of Ley 97, and Acuerdo 426 is in force from its publication on 13 June. A cell that turns on a rule of the regulation on those days should say so in its notes.
- **What was begun earlier goes on under the old rules.** The second transitional provision of Ley 146 keeps the earlier law for the disciplinary proceedings and the changes of post begun before it, and the second one of Acuerdo 426 keeps Ley 97 and its regulation for the disciplinary proceedings and the revocations begun under them. Both except the guarantees of defence. The mirror ends Ley 97 on 1 February 2022 all the same.
- **No later change to either was found** in the text of the issues from February 2022 to 24 November 2026.

**Decreto-Ley 67/1983 is the law on the central administration of the State from 19 April 1983,** and Decreto-Ley 147/1994 reorganises its bodies from 21 April 1994. A cell that rests on either should read this first. [Import of Decreto-Ley 67](https://github.com/lefttocodify/open-world-texts/pull/274), [Import of Decreto-Ley 147](https://github.com/lefttocodify/open-world-texts/pull/275)

- **Decreto-Ley 147 names no article of Decreto-Ley 67.** Its first final provision keeps the earlier one in force «en todo lo que no se oponga a lo dispuesto en el presente Decreto-Ley». So the mirror ends only article 28 in 1994, the list of the central bodies, and holds the other articles in their words of 1983.
- **Some of those words name bodies that no longer exist.** Articles 2, 5, 22, 54 to 62, 83, 86 and 87 of Decreto-Ley 67 name bodies that Decreto-Ley 147 ends or renames. Its fourth final provision has such names read as those of the bodies that take over their functions.
- **Article 28 before 1994 may lack bodies.** The first final provision of Decreto-Ley 147 names other laws and decree-laws of 1980 to 1990 on the central bodies, which were not read.
- **Articles 52 and 53, from November 1994 to 12 August 2010.** Acuerdo 2817 of the Consejo de Ministros, of 25 November 1994, approved the common duties, powers and functions of the central bodies and of their heads. Its text was not found, so whether it displaces these two articles is open. A cell that rests on them on those days should say so in its notes.
- **The first special provision, on the Arbitraje Estatal,** may have ended before 2010. Decreto-Ley 241/2006 says that Decreto-Ley 129/1991 ended that system. The text of Decreto-Ley 129 was not found.
- **The second special provision, on the Banco Nacional as central bank.** Decreto-Ley 172, of 28 May 1997, gives that function to the Banco Central de Cuba. It does not name Decreto-Ley 67, so the mirror holds the words until 12 August 2010.
- **What went on after 13 August 2010.** The first transitional provision of Decreto-Ley 272 keeps articles 29 to 37, 39, 41, 42 and 49 to 51 and the third and fourth special provisions «hasta tanto se dicte la norma legal correspondiente que los sustituya». Ley 134, which repeals Decreto-Ley 272, names none of them.
- **Article 42 creates two councils.** Decreto-Ley 257/2007 ends it as to the Consejo de Dirección alone. Its part on the Consejo Técnico Asesor went on, but no publication prints the wording that was left, so the mirror has a marker from 3 January 2008. Decreto-Ley 257 is not held.
- **Ley 186 repeals Decreto-Ley 67 «en lo que corresponda»,** from 9 November 2026. Its third special provision leaves out «la organización y funcionamiento de las instituciones armadas». So for the ministries of the armed forces and of the interior the end of articles 29, 30, 33 to 37, 39 and 41 is less sure than the markers show.
- **The third and fourth special provisions of Decreto-Ley 67,** on the armed forces and on the customs, have no marker. How far «en lo que corresponda» reaches them is open, so a cell must not take them as surely in force after 8 November 2026.
- **Four articles of Decreto-Ley 147 are not held,** because the Gazette’s scan has faded. In article 7, on the ministry for foreign investment, one line cannot be read. In article 8, on the ministry of finance, the first line cannot, and in article 10, on the ministry of labour, the first line of the second paragraph.
- **Article 18 of Decreto-Ley 147 is the list of the 32 central bodies, and is one of the four.** Thirty names can be read. Of the third item only «Ministerio de Ciencia» and the first letter of the next word can, and of the eighteenth only «Industria Pesquera». Article 11 prints the first name whole, «Ministerio de Ciencia, Tecnología y Medio Ambiente», and article 17 names the ministry «de la Industria Pesquera».
- **Article 17 of Decreto-Ley 147 has no wording from 6 March 2009.** Decreto-Ley 264/2009 repeals it «en lo atinente», for the ministries that it merges. The rest went on, but no publication prints the wording that was left.
- **Later decree-laws end or rename ministries that article 17 of Decreto-Ley 147 names, before its marker of 2009.** Decreto-Ley 193/1999 ends the ministry of building materials, and Decreto-Ley 204/2000 renames that of communications. Both change article 18 by name, and not article 17.
- **Decreto-Ley 296/2012, on the Instituto de Aeronáutica Civil, was not read,** because the file of its issue was not found. By its subject it touches articles 17 and 18, which have no wording by then.
- **Other bodies that Decreto-Ley 147 creates or moves may have ended before 2026** by norms that do not name it. The markers follow the norms that name its provisions.

**Decretos-Leyes 217, 247 and 270 are the special social security schemes that Decretos-Leyes 297, 298 and 312 replaced.** Each is held whole. The Gazette’s record of each, as captured in 2021, names no norm that changes it. [Import of the three](https://github.com/lefttocodify/open-world-texts/pull/267)

- **The first day of Decreto-Ley 247 is counted,** as said under the days in force below. A cell must not cite it as a day that the text names.
- **Decreto-Ley 247 is for tobacco, coffee and cocoa.** Its second special provision lets the ministry of labour and the Central de Trabajadores de Cuba apply it to the holders of land for other crops. No act that did so is held.
- **Decreto-Ley 270 was not alone.** Decreto-Ley 312 repeals it together with resolutions of 1994, 1998, 2001 and 2005, which are not held. Nor are Decretos 132/1986 and 259/1998, the norms that Decreto-Ley 270 repeals. A cell on artists should say so in its notes.

Decreto-Ley 19/2020 sets one new scale of contributions for the special regimes, from 1 January 2021, in its article 4. It prints no article of the decree-laws that it changes. So the mirror has a marker on the scale in each of Decretos-Leyes 278, 298, 306, 312, 351, 382 and 5, and the new scale is to be cited from article 4 itself. Decretos-Leyes 312 and 382 have a scale of their own again from 25 November 2026. From 3 December 2024, Decreto-Ley 80 has the scheme for the persons of Decretos-Leyes 297 and 298. Its 59 first texts say `not-yet-in-force`, because the only capture of the file is older than their first day, but its norm entry gives the true state, `in-force`. Decreto-Ley 312 has two norm entries, and the later one, which also names Decreto-Ley 140, is the current one. [Import of Decretos-Leyes 297 and 298](https://github.com/lefttocodify/open-world-texts/pull/204), [Import of Decreto-Ley 312](https://github.com/lefttocodify/open-world-texts/pull/203), [Import of Decreto-Ley 80](https://github.com/lefttocodify/open-world-texts/pull/214), [Decreto-Ley 312’s wordings of 2026](https://github.com/lefttocodify/open-world-texts/pull/215) [Import of six decree-laws on special regimes](https://github.com/lefttocodify/open-world-texts/pull/224)

**Article 14 of Decreto-Ley 5 needs care.** It works out the pension on the average of the last fifteen years. Articles 1, 6 and 7 of Decreto-Ley 19 give their own way, on the last five years, and name the members of these cooperative units too. Decreto-Ley 19 suspends article 14 of the earlier Decreto-Ley 351, and not that of Decreto-Ley 5. No text that was read says which of the two applies from 25 April 2021. The mirror holds article 14 as printed. [Import of Decretos-Leyes 351 and 5](https://github.com/lefttocodify/open-world-texts/pull/223)

Decreto-Ley 284/2011 changes Decreto-Ley 278 from 6 September 2011, its publication, and says that it applies backwards «en todo cuanto sea favorable a los trabajadores». The mirror holds its wordings from the day of publication only. The snapshots of Decretos-Leyes 278 and 306 say `in-force` and those of Decretos-Leyes 5 and 48 say `not-yet-in-force`, because the files were captured earlier; the norm entries give the true state, `repealed`. [Import of six decree-laws on special regimes](https://github.com/lefttocodify/open-world-texts/pull/224)

Resolución 29 is in force from 1 January 2021, and the markers on Resolución 25 have that day. But Resolución 29’s second final provision applies it from 1 December 2020, to the wages paid in January 2021. A cell on the wages of December 2020 should read that provision too. [Import of Resolución 25](https://github.com/lefttocodify/open-world-texts/pull/193)

**Resoluciones 11 and 30 of 2005 come before Resolución 29.** Resolución 11 sets the lowest wage of the scale at 225 pesos a month from 1 May 2005, and Resolución 30 the single wage scale, whose first group has the same 225 pesos. [Import of both](https://github.com/lefttocodify/open-world-texts/pull/271)

- **In the budgeted sector they end earlier, and no marker says so.** Item Decimoséptimo of Resolución 25/2019 leaves both without effect «para la actividad presupuestada» from 1 July 2019. For the other employers they are in force until 31 December 2020, so the mirror ends them on 1 January 2021 only. A cell that cites either for a day from 1 July 2019 must read that item too.
- **Resolución 30 states no first day.** It is dated 25 November 2005 and was published on 28 March 2006. It is held from its publication, and a cell must not cite that as a stated day.
- **December 2020** needs the same care as Resolución 25, as said above.
- **Later changes.** The Gazette’s record of Resolución 30, as captured in 2022, lists none. That of Resolución 11 could not be opened. Later resolutions set the wages of single sectors, as the list in the first final provision of Resolución 29 shows, and most of them are not held.

Resolución 73 ended its part of Resolución 29 for the state companies that apply Decreto 53/2021, and Resolución 15 ended it for the budgeted sector. The mirror has no wording that is in force for some employers only, so its marker comes on the first of those days, although the wage scale still ruled in the budgeted sector until 1 July 2026. [Import of Resolución 29](https://github.com/lefttocodify/open-world-texts/pull/147), [Marker on its wage scale](https://github.com/lefttocodify/open-world-texts/blob/5f8ed08021604e52d723f095cb511f4d29a59d86/CU/goc-2020-794-ex69/segundo%402021-09-16.es.md)

**Resolución 15/2026 was printed twice.** Its first print, `GOC-2026-394-O60`, came out on 17 July 2026. The Gazette then published a corrected copy, `GOC-2026-413-ES8`, on 28 July 2026. Five provisions differ, and the mirror holds each in its corrected wording from 28 July, with a marker from 1 to 27 July. Only item Segundo e) changes a rule: the last group of the scale for «cuadros» is «XXXII» where the first print has «XXII». Item Primero, the wage scale, differs only in a capital letter of its heading, and **every figure of the scale is the same in both prints**. The other thirteen provisions come from the first print, as `official`. The corrected copy comes from Legalis’s file, as `secondary`, because no official file of that issue was found. [Import of Resolución 15](https://github.com/lefttocodify/open-world-texts/pull/221)

The markers on articles 26, 39, 52 and 62 of Ley 105, those on articles 76, 77, 111, 126, 165 and 194 of Decreto 283, that on article 19 of Decreto-Ley 298, that on article 12 of Decreto-Ley 312 and that on article 20 of Decreto-Ley 382, leave a gap. Their suspension seems to be over, but no official text that was found names the day on which it ended, so the mirror holds no wording of them after 1 January 2021. [Import of Ley 105](https://github.com/lefttocodify/open-world-texts/pull/149), [Import of Decreto 283](https://github.com/lefttocodify/open-world-texts/pull/163), [Marker on article 26](https://github.com/lefttocodify/open-world-texts/blob/8e5078aeaa92b99466fa323b44947ea844d1da59/CU/go-2009-ex4-ley-105/articulo-26%402021-01-01.es.md)

**Ley 77/1995 is the law on foreign investment from 6 September 1995 to 27 June 2014,** and is held whole, from a scan. [Import of Ley 77](https://github.com/lefttocodify/open-world-texts/pull/271)

- **The benefits granted under it outlive it.** The first transitional provision of Ley 118 keeps those granted under Decreto-Ley 50/1982 and Ley 77 «durante todo el plazo de vigencia de la asociación económica internacional o de la empresa de capital totalmente extranjero». A marker says only that the text of Ley 77 is no longer in force. A cell on a benefit kept after 27 June 2014 must rest on that provision of Ley 118 too.
- **Decreto-Ley 50/1982 is not held.** The first final provision of Ley 77 repeals it, and its first transitional provision keeps the benefits granted under it.
- **Its last day rests on the first day of Ley 118,** which comes from the Chamber of Commerce, as said below.
- **Later changes.** The Gazette’s record of the law, as captured in February 2026, names none.

Decreto-Ley 128/2026, `GOC-2026-484-O73`, changes Ley 118 from 3 September 2026. Two of its changes need care:

- **Article 25** has no wording from that day, because the decree-law prints its second paragraph only.
- **Article 30** is held as the decree-law prints it. The Gazette’s annotated edition of Ley 118, `GOC-2026-494-ES11`, contradicts that wording: it also keeps older paragraphs of the article. That edition was read in a news site’s copy only, because no official copy was found. A cell that rests on article 30 from 3 September 2026 should say so in its notes.

The National Assembly approved a new foreign investment law on 18 December 2026. Its bill repeals Ley 118 and takes effect seven days after its publication. No publication of the law was found by 24 December 2026, so the mirror marks nothing from it, and a cell that cites Ley 118 should look for it again. [Import of Ley 118](https://github.com/lefttocodify/open-world-texts/pull/189), [Report of the ministry](https://www.mincex.gob.cu/cuba-aprueba-una-nueva-ley-de-inversion-extranjera-con-incentivos-fiscales-mayores-garantias-y-nuevas-oportunidades-de-negocios/), [Bill](https://www.parlamentocubano.gob.cu/sites/default/files/documento/2026-12/proyecto-ley-inversion-extranjera.pdf)

Decreto-Ley 142/2026 raises the ceilings of the deficit and of the public debt that articles 3.1 and 41 of Ley 181 set, from 24 November 2026. No official file of its issue, No. 98 Ordinaria, was found, so it was read in Legalis’s copy. It prints article 41 whole, and the mirror holds that wording as `secondary`. Of article 3 it prints only the first paragraph, so the mirror has a marker there. [Wordings of 2026 of Ley 59 and Ley 181](https://github.com/lefttocodify/open-world-texts/pull/222)

Decreto-Ley 140, `GOC-2026-655-O97`, prints anew articles 3, 4, 5, 7, 8, 11 and 93 of Ley 105, articles 1, 6, 11 and 60 of Decreto-Ley 312, articles 2 and 8 of Decreto-Ley 80, articles 3, 17 and 18 of Decreto-Ley 382 and articles 1, 5 and 9 of Decreto-Ley 92, in force from 25 November 2026. It also prints anew article 6 of Decreto-Ley 57, articles 1, 3, 6 and 11 of Decreto-Ley 73 and articles 1, 5, 10 and 13 of Decreto-Ley 85, from the same day. In the same issue and from the same day Decreto 186, `GOC-2026-656-O97`, prints articles 195, 216 and 217 of Decreto 283 anew and adds its second and third special provisions. The Gazette’s own PDF of that issue could not be had, live or in an archive’s capture, so the mirror takes these thirty-three texts from Legalis’s copy, and their `tier` is `secondary`. The other Cuban texts with that tier are the five corrected wordings of Resolución 15, those of 2026 of articles 208, 215 and 467 of Ley 59 and of article 41 of Ley 181, the texts from the National Assembly’s pages of Ley 4, Ley 21, Ley 37, Ley 51, Ley 54, Ley 55 and Ley 59, and all of Decreto 358. No archive’s capture of Legalis’s copy was found either, so the wordings link none. [Import of Decreto-Ley 140’s wordings](https://github.com/lefttocodify/open-world-texts/pull/152), [Import of Decreto 283](https://github.com/lefttocodify/open-world-texts/pull/163), [Import of Decreto-Ley 80](https://github.com/lefttocodify/open-world-texts/pull/214), [Decreto-Ley 312’s wordings of 2026](https://github.com/lefttocodify/open-world-texts/pull/215), [Article 3 from 25 November 2026](https://github.com/lefttocodify/open-world-texts/blob/c1094e4b848b6814d4aca3a97ff79b9c6ad5d795/CU/go-2009-ex4-ley-105/articulo-3%402026-11-25.es.md), [Legalis’s page of the decree-law](https://legaliscuba.org/normativa/decreto-ley-140-de-2026-de-consejo-de-estado)

**Decreto 325/2014 is the regulation of Ley 118 from 28 June 2014.** It is held whole as first published, with the later wordings that three decretos print. [Import of the eleven norms on foreign investment and civil defence](https://github.com/lefttocodify/open-world-texts/pull/291)

- **Decreto 347/2018, from 1 September 2018.** It prints article 16 whole. Articles 10, 28, 35 and 60 and the first final provision are put together from the wording of 2014 and the part that it prints. No publication prints any of them in one piece.
- **Decreto 366/2019, from 21 February 2020.** It prints article 60 whole.
- **Decreto 153/2026, from 9 July 2026.** It prints articles 4, 9, 14, 16, 19, 26, 34, 35 and 36 whole. Articles 15 and 22 are put together from the wording of 2014 and the part that it adds.
- **Articles 5, 11, 12, 24 and 25 have no wording from 1 September 2018,** and article 4 none until 9 July 2026. Decreto 347 names letters and parts of articles 4, 5, 12, 24 and 25 and prints other opening words too, so a wording put together would be a judgment. In article 11 it repeals two letters. Decreto 153 repeals articles 12, 24 and 25 whole, and replaces or adds parts of article 11 without printing it in one place.
- **The Gazette’s consolidated editions are not a source here:** `GOC-2018-590-EX48`, `GOC-2020-278-ES2`, `GOC-2026-387-ES7` and `GOC-2026-495-ES11`. A cell must not quote the regulation from them.

**Work under foreign investment has had four regulations since 2014, with no gap between them:** Resolución 16/2014 to 31 August 2018, Resolución 14/2018 to 31 December 2020, Resolución 33/2020 to 2 September 2026, and Resolución 56/2026 from 3 September 2026. [Import of the eleven norms on foreign investment and civil defence](https://github.com/lefttocodify/open-world-texts/pull/291)

- **December 2020.** The fourth final provision of Resolución 33 applies it «a partir del 1ro. de diciembre, con los pagos de salarios que se efectúan en el mes de enero de 2021». The mirror holds it from 1 January 2021 all the same. A cell on the wages of December 2020 should read that provision too.
- **Articles 9 and 10 of Resolución 33** have a second wording from 27 September 2023, by Resolución 11/2023.
- **Resolución 42/2014 is not held yet.** It was published in No. 53 Extraordinaria of 16 December 2014 and fixes at 2 the coefficient that article 13 c) of Resolución 16 speaks of. It changes no word of that resolution, so there is no marker for it. Resolución 33 repeals it. A cell on pay under foreign investment before 2021 should say so in its notes.

**In the Zona Especial de Desarrollo Mariel, Resolución 42/2020 rules pay until 30 September 2021 and Resolución 78/2021 from 1 October 2021.** The second was in force before it was published: it names 1 October, and the Gazette published it on 13 October 2021. The mirror holds it from the day that it names, as it does Acuerdo 87/2022. A cell whose answer turns on the days from 1 to 12 October should say so in its notes. [Import of the eleven norms on foreign investment and civil defence](https://github.com/lefttocodify/open-world-texts/pull/291)

**The end of Resolución 20/2015 is not known.** It rules the staff supplied to foreign entities, and Resolución 62/2026 rules that of foreign representations from 2 October 2026. [Import of the eleven norms on foreign investment and civil defence](https://github.com/lefttocodify/open-world-texts/pull/291)

- **Between them stands Resolución 61/2021, of 31 May 2021, whose text, issue and day of publication were not found.** By its title it is on the same matter. It is known from Resolución 62, which repeals it by name.
- **So the markers of 31 May 2021 are a limit of what can be shown.** They do not say that Resolución 20 ended on that day. The Gazette’s record of it lists no repeal, and its norm entry gives no end. A cell on a day from 31 May 2021 to 1 October 2026 has no wording to cite, and should say why.
- **The markers link No. 82 Ordinaria of 2026,** the issue that names Resolución 61/2021, because no issue of that resolution is known.
- **Article 2** has a second wording from 17 February 2016, by Resolución 1/2016.

**Six resolutions of the Ministerio de Finanzas y Precios on the sales tax on farm products follow each other from 2021 to 2026,** and the mirror holds four: Resoluciones 21/2021, 16/2022, 305/2023 and 348/2025. None of the four repeals the one before it, and none says until when it holds, so they stand side by side without an end. **A cell goes by the year that each names,** and must not take the days in the mirror alone. [Import of the eleven norms on tax, seafarers and prison work](https://github.com/lefttocodify/open-world-texts/pull/290)

- **Resolución 21/2021** names no year.
- **Resolución 16/2022** «surte efecto para las operaciones realizadas en el año fiscal 2022». It is in force from 7 February 2022, and its effect on operations starts on 1 January 2022. How a cell treats January 2022, or a day after that year, is for the cell to say.
- **Resoluciones 305/2023 and 348/2025** name the years 2024 and 2026 in their recitals, which the mirror does not hold.
- **For 2023 and 2025** the resolutions are 18/2023 and 18/2025. They are not held yet: their files are the two of Directorio Cubano that [Publishers](#publishers) names.
- **Resolución 86/2018 came before them,** for farm products in Artemisa and Mayabeque. The final provision of Resolución 21 repeals it, with Resoluciones 22/1994, 244/2002 and 166/2006 of the same ministry. The mirror holds none of the four.

**Resoluciones 348 and 350 of 2021 end with a doubt of fifteen days.** Resolución 307/2023 repeals the first, on cooperatives, and Resolución 306/2023 the second, on companies. Neither says when it enters into force. Each says that it applies to the operations carried out from 1 January 2024, and both were published on 16 January 2024. The mirror ends the old ones and starts the new ones on the day of publication. A cell on operations from 1 to 15 January 2024 should read the second final provision of the new ones too. Resolución 349/2021, which Resolución 307 also repeals, is not held. [Import of the eleven norms on tax, seafarers and prison work](https://github.com/lefttocodify/open-world-texts/pull/290)

**The Acuerdo of the Council of State of 13 December 2019 was published after the day that it sets.** Its item Primero puts the governors’ and vice governors’ taking of office, and the constitution of the provincial councils, on 8 February 2020. The Gazette published it on 25 March 2020, and it states no first day, so the mirror holds it from then. A cell can take 8 February 2020 from its words, and should say that they were published later. [Import of the eleven norms on tax, seafarers and prison work](https://github.com/lefttocodify/open-world-texts/pull/290)

**For civil defence and disasters the mirror holds Decreto-Ley 170/1997 and Directiva 1/2022 of the Consejo de Defensa Nacional.** [Import of the eleven norms on foreign investment and civil defence](https://github.com/lefttocodify/open-world-texts/pull/291)

- **The text of Decreto-Ley 170 is typed from the page images.** It was compared with the copy in FAOLEX, which is not open as a source, and every difference was settled on the image.
- **Its later changes were not looked for in every year.** None was found in the mirror, in the text of nearly all issues from 2013 to 2026, in the Gazette’s own record or on the web, and norms of 2022 to 2026 cite it as in force. The issues from 1997 to 2012 were not searched whole.
- **The Gazette’s record of Decreto-Ley 170 names the wrong subject.** It calls it a norm on the Banco Nacional.
- **The rules before the directive are not held.** Directiva 1/2010 and the Reglamento of the Consejo de Defensa Nacional of 2006 were not found in the Gazette.

**Decreto-Ley 81/2023 prints its first final provision as «PRIMERO».** Its id is therefore `goc-2024-19-o6/primero`, and the mirror has no `disposicion-final-primera` of it. [Import of the eleven norms on tax, seafarers and prison work](https://github.com/lefttocodify/open-world-texts/pull/290)

Some days in force are not named by any official text that was found:

- **Counted from the norm’s own clause**, which gives a period from publication. The day of publication is not counted. These are Decreto-Ley 40, Ley 1312, Ley 21, Ley 59, Decreto-Ley 195, Decretos-Leyes 196 and 197, Decreto-Ley 247, Decreto-Ley 13, Decreto Presidencial 208, Decretos-Leyes 58, 65 and 67, Ley 97, Ley 134, Ley 158, Ley 167, Ley 171, Ley 172, Ley 173, Decreto 136, Ley 189, Decretos-Leyes 5, 48, 80, 81 and 92, Resolución 14/2018, Resoluciones 348 and 350 of 2021 and Directiva 1/2022. So are the days of the changes that Ley 175 makes to Ley 51, Resolución 284/2025 to Resolución 249, Ley 186 to Ley 134, Decreto-Ley 107 to Decreto-Ley 21 and to Ley 113, Decretos-Leyes 343, 354, 49 and 93 and Ley 187 to Ley 113, Decretos-Leyes 227, 263, 358, 14 and 130 and Leyes 175 and 185 to Ley 59, Decreto-Ley 175/1997 to Ley 62, Decreto-Ley 236/2004 to Decreto-Ley 197, Decreto-Ley 140 to Ley 105 and to Decretos-Leyes 57, 73, 80, 85, 92, 312 and 382, and Decreto 186 to Decreto 283, Decretos 347/2018 and 366/2019 to Decreto 325 and Resolución 11/2023 to Resolución 33/2020, of the markers that rest on Ley 172 and Ley 189, of the marker on article 635 of Ley 141, and of the markers that end Decretos-Leyes 297, 298 and 5 on 3 December 2024, Decreto-Ley 351 on 25 April 2021, Decretos-Leyes 278 and 306 on 18 September 2021, Decretos-Leyes 48 and 65 on 18 September 2024, Decreto-Ley 196 on 17 June 2021 and Decreto-Ley 197 on 27 March 2023. Ley 116 is in force «dentro de los ciento ochenta días posteriores a su aprobación», and is held from the last day that this allows, 18 June 2014. Decreto 326 is in force together with it, and the marker on article 7 of Ley 105 has the same day. Ley 185 counts seven working days and does not say whether Saturdays count: the markers on articles 150 to 155 and 467 of Ley 59 have 18 September 2026, which leaves Saturdays out, and with them the day is 17 September. Resolución 16/2022 counts five days from its signature, on 2 February 2022, and not from its publication. Decreto-Ley 247 begins «a partir de los seis meses posteriores a su publicación», on 29 June 2007: the count goes to the day of the same number, 29 December 2007, and the reading not taken, that it begins once the six months have passed, gives 30 December. [Import of Ley 134](https://github.com/lefttocodify/open-world-texts/pull/139), [Import of Ley 158](https://github.com/lefttocodify/open-world-texts/pull/140), [Import of Ley 167](https://github.com/lefttocodify/open-world-texts/pull/142), [Import of the migration norms](https://github.com/lefttocodify/open-world-texts/pull/138), [Import of Ley 172](https://github.com/lefttocodify/open-world-texts/pull/130), [Import of Ley 189](https://github.com/lefttocodify/open-world-texts/pull/134), [Import of Decreto-Ley 21](https://github.com/lefttocodify/open-world-texts/pull/146), [Import of Ley 105](https://github.com/lefttocodify/open-world-texts/pull/149), [Import of Decreto-Ley 140’s wordings](https://github.com/lefttocodify/open-world-texts/pull/152), [Import of Ley 116 and Decreto 326](https://github.com/lefttocodify/open-world-texts/pull/162), [Import of Decreto 283](https://github.com/lefttocodify/open-world-texts/pull/163), [Import of Ley 113](https://github.com/lefttocodify/open-world-texts/pull/177), [Import of Decreto-Ley 195](https://github.com/lefttocodify/open-world-texts/pull/196), [Import of Ley 141](https://github.com/lefttocodify/open-world-texts/pull/200), [Import of Decretos-Leyes 297 and 298](https://github.com/lefttocodify/open-world-texts/pull/204), [Import of Ley 59](https://github.com/lefttocodify/open-world-texts/pull/211), [Import of Ley 62](https://github.com/lefttocodify/open-world-texts/pull/220), [Import of Decreto-Ley 80](https://github.com/lefttocodify/open-world-texts/pull/214), [Decreto-Ley 312’s wordings of 2026](https://github.com/lefttocodify/open-world-texts/pull/215)
- **Not stated at all.** The practice for Cuba is this: where a norm states no first day and no official text that was found names one, the mirror uses the day of publication, the earliest on which the norm could bind. A cell must not cite that day as one that the norm states. There are thirty-three such norms: five that change Resolución 249/2015, which are Resolución 115/2020, from 27 February 2020, Resolución 218/2020, from 15 May 2020, Resolución 362/2021, from 22 September 2021, Resolución 492/2022, from 27 September 2022, and Resolución 285/2025, from 15 December 2025; Decreto 358/1944, from 3 March 1944; Decreto 1271/1959, which changes Decreto 358, from 24 April 1959; Ley 121/2016, which changes articles 26 and 73 of Ley 120, from 25 August 2016; Decreto-Ley 12/2020, from 31 July 2020, and Decreto-Ley 24/2020, from 10 December 2020, which change Ley 130; Decreto-Ley 344/2016, from 17 January 2017; Decreto-Ley 27/2020, from 10 March 2021; Decreto 330/2015, which changes Decreto 26, from 27 August 2015; Decreto-Ley 248/2007, from 2 July 2007; Decreto 283/2009, from 24 April 2009; Acuerdo 24/2020, from 25 March 2020; Acuerdo 5/1991, from 22 February 1991; Acuerdo 46/1997, from 2 February 1998; Resolución 30/2005, from 28 March 2006; Decreto-Ley 66/2022, which repeals articles 444 to 447 of Ley 59, from 27 December 2022; Decreto-Ley 57/2021, from 10 December 2021; Decreto-Ley 61/2022, which changes article 6 of Ley 144, from 26 April 2022; Resolución 20/2015, from 29 September 2015, and Resolución 1/2016, which changes its article 2, from 17 February 2016; the Acuerdo of the Council of State of 13 December 2019, from 25 March 2020; Resolución 21/2021, from 19 February 2021; Resoluciones 305, 306 and 307 of 2023, from 16 January 2024; and four that change Ley 113, which are Resolución 424/2014, from 16 October 2014; Decreto-Ley 333/2015, from 3 November 2015; Decreto-Ley 385/2019, from 6 November 2019; and Resolución 300/2021, from 22 July 2021. The mirror’s norm entries of Decreto 358, Decretos-Leyes 344, 27 and 248, Decreto 283, Resoluciones 30/2005, 20/2015, 21/2021, 305/2023, 306/2023 and 307/2023, Acuerdo 5 and the Acuerdo of 13 December 2019 give `null` as their day in force. That of Acuerdo 24 gives 25 March 2020, that of Decreto-Ley 57 gives 10 December 2021 and that of Acuerdo 46 gives 2 February 1998, all three by an error of the import: the publisher states no such day. Three provisions of Ley 82 are held in the same way from its publication, 14 July 1997: the transitional provision and the third and fourth final provisions. The sixth final provision takes them out of the law’s first day, 1 January 1998, and names no other. The eighth final provision of Ley 97 is held from its publication too, 9 April 2003, because it gives 180 days from that day to issue the regulation. [Import of Ley 72 and Decreto-Ley 248](https://github.com/lefttocodify/open-world-texts/pull/182), [Import of Decreto 283](https://github.com/lefttocodify/open-world-texts/pull/163), [Import of Ley 113](https://github.com/lefttocodify/open-world-texts/pull/177), [Import of Ley 82 and Ley 83](https://github.com/lefttocodify/open-world-texts/pull/195), [Import of Acuerdo 24](https://github.com/lefttocodify/open-world-texts/pull/206), [Import of Ley 59](https://github.com/lefttocodify/open-world-texts/pull/211)
- **From the Chamber of Commerce, not from a legal text.** Ley 118 is in force «a los noventa días siguientes de su aprobación», on 29 March 2014. The count alone allows 27 June and 28 June 2014. The mirror holds the law from 28 June, the day that the Cuban Chamber of Commerce gave on its site in 2015. Decreto 325 and Resolución 16/2014 count the same ninety days from the approval of that law, and are held from the same day. For them too the bare count gives 27 June, and the reading not taken is that day. A cell whose answer turns on the first day of any of the three should say so in its notes. [Import of Ley 118](https://github.com/lefttocodify/open-world-texts/pull/189), [Archived page of the Chamber](https://web.archive.org/web/20150411124706/http://www.camaracuba.cu/index.php/es/component/content/article?id=75)
- **From press reports only.** Ley 160 is in force ninety working days after its publication, and does not say whether Saturdays count. The count gives 29 April 2023 if every Saturday is worked and 23 May 2023 if none is. The mirror holds it from 10 May 2023, the day that Cuba’s news agency gave in its report of the prosecution service’s account to the Council of State. The markers that end Ley 83 and its Reglamento rest on the same day. A cell whose answer turns on the first day of Ley 160, or on the last day of Ley 83 or of its Reglamento, should say so in its notes. [Import of Ley 160](https://github.com/lefttocodify/open-world-texts/pull/141)

Two more days come from an official text other than the norm. Ley 151 is held from 29 November 2022, the day that a recital of the Supreme Court’s Instrucción 274/2022 gives. Ley 152, published the same day with nearly the same clause, is held from that day too. No official text that was found names it for Ley 152, so a cell whose answer turns on that day should say in its notes that it rests on the count of Ley 151. The Código de las Familias is in force once ratified by referendum, and is held from its publication as ratified, 27 September 2022, the day that a recital of Ley 178 gives. [Import of Ley 151](https://github.com/lefttocodify/open-world-texts/pull/131), [Import of Ley 152](https://github.com/lefttocodify/open-world-texts/pull/212), [Import of the Código de las Familias](https://github.com/lefttocodify/open-world-texts/pull/137)

The Gazette’s later edition of the whole Constitution, special issue No. 9 of 6 November 2025, prints article 165 without its second paragraph, on the publication of laws in the Gazette. Neither the Gazette’s record of the Constitution, captured on 10 November 2026, nor the reform law names that change. The mirror holds article 165 as the 2019 issue prints it. [Special issue PDF capture from the Assembly site](https://web.archive.org/web/20261209001332/https://www.parlamentocubano.gob.cu/sites/default/files/documento/2026-01/goc-2025-es9_0.pdf), [Archived Gazette record of the Constitution](https://web.archive.org/web/20261110141821/https://www.gacetaoficial.gob.cu/es/constitucion-de-2019-de-asamblea-nacional-del-poder-popular), [Article 165 in the mirror](https://github.com/lefttocodify/open-world-texts/blob/c85be606e1a8b187f1c036263255c0e2d4eaa9c9/CU/goc-2019-406-ex5/articulo-165%402019-04-10.es.md)

## What could not be checked

elTOQUE reports that since at least 3 December 2026 the Gazette’s site has answered with error 403 from the United States and from countries in Latin America and Europe, while people in Cuba told it that the site opens there. The Wayback Machine’s captures of the Gazette’s index agree: the site answered 200 in those up to 24 November 2026, and 403 in those of 6 and 13 December 2026. elTOQUE says that it now gets the new issues another way and shares them in Legalis. So for an issue published since then, Legalis may hold the only copy that can be reached from outside Cuba, besides any copy that the National Assembly posts. [elTOQUE’s report, archived](https://web.archive.org/web/20261216045114/https://eltoque.com/cuba-gaceta-oficial-bloqueada-exterior-solucion-legalis), [The Wayback Machine’s captures of the Gazette’s index](https://web.archive.org/cdx/search/cdx?url=www.gacetaoficial.gob.cu/es&from=20261101&fl=timestamp,statuscode)

The link patterns above come from captures of the Gazette’s own pages and files and the Assembly’s official copies. A Gazette permalink policy, the completeness of the online archive, and the legal status of the electronic edition relative to the print edition still need verification. The status of any concordance proposed for import needs to be checked against the notice and the relevant official issues.

It is not known whether Legalis holds every issue from 1990 on, how it has obtained the issues published since December 2026, or how it gives a norm its status label: no page checked says. Nor is it known whether its copy of an issue outside the 37 compared is the Gazette’s file. Legalis’s link patterns above come from captures of its own pages, files and data.
