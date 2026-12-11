# Spain's decree: review 109

A dual-model reading, assigned by issue #109 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Powers/Decree/V1.lean`, read again as it is since laws #104. It asks for three things: the steps that make a decree, the matters a decree may deal with, and the steps by which the legislature must approve it, with any deadline as a step. A decree is a measure with the force of an act that the executive makes on its own authority in ordinary times. The topic leaves out delegated legislation, the condition on which a decree may be made, whether a decree may amend an act, the effects of a decree that lapses, the decrees of a region, and the matters the constitution keeps for another kind of law or procedure where the text on decrees does not name that kind of law: such a reservation binds every measure that is not of that kind and goes in the notes.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 78, 79 and 86 of the Constitution and articles 78 and 79 of the Standing Orders of the Congress of 1982. `Local.lean` has one fact, whether the Congress is dissolved, and its comment says that article 78.2 of the Constitution has the Congress's standing committee take on its powers under article 86 once the Congress is dissolved or its term has expired. So the reader knew these provisions and that fact before the search.
- Core's `OWL/Core/Matter.lean`, `Among.lean`, `Step.lean`, `Vote.lean`, `Actor.lean`, `Duration.lean` and `Cell.lean`, for the list of matters, the two ways to say which of them a power reaches, the forms of a step, a threshold and a period, and for what follows a deadline: `fails`, `proceeds`, or `unstated` where the text puts a duty to act in time and states no consequence.
- Zedland's cases on the same topic, `OWL/World/ZZ/Cells/GovPowersDecree/Cases.lean`, for the shape of a case. Its law is invented.
- `docs/lint.md`, on what a cases file may hold. It allows no way to look inside a list of matters: an arm names a constructor alone, so the cases on matters compare whole lists.
- The assignment, which kept the earlier conventions and gave two more: an ordinary vote of the Congress is more than half of the members present with a quorum of more than half of all members, on article 79 of the Constitution, and the Standing Orders' «mayoría simple» is read the same; and a matter the text names and Core's list does not hold is an `other` in the text's own words, not read through to a wider matter that Core does list.
- The text mirror at the pinned commit `a23bcefb8931`, whose folder `ES` holds 28 norms.

Seen before the cases: the same author's cells read for reviews 64, 65, 74, 77, 79, 80, 87, 97, 103 and 107 earlier in the same session. The branch was started without listing `main`'s log and without printing the subject of any commit of `main`. The cell's pull request, its description and its commit message were not opened.

The search of the mirror, in every snapshot of the 28 norms in `ES` at `a23bcefb8931`: `Decretos-leyes`, `Decreto-ley`, `Real Decreto-ley`, `Reales Decretos-leyes`, `disposiciones legislativas provisionales`, `disposiciones legislativas`, `extraordinaria y urgente necesidad`, `convalidación`, `convalid`, `Diputación Permanente`, `treinta días siguientes`, `legislación delegada`, `Decretos Legislativos`, `fuerza de ley`, `rango de ley`, `como proyectos de ley`, `como proyecto de ley`, `legislación de urgencia`, `decretos con fuerza`, `ordenamiento de las instituciones básicas`, `Derecho electoral general` and `régimen de las Comunidades Autónomas`, and `decreto` in the organic law on the states of alarm, exception and siege (`boe-a-1981-12774`).

- `Decretos-leyes` and `Decreto-ley`, in either case of the letters, name article 86 of the Constitution; articles 57 and 151 of the Standing Orders of the Congress (`boe-a-1982-5196`); articles 5, 23, 24 and 26 of the Government Act (`boe-a-1997-25336`); and article 28 of the Organic Law of the Constitutional Court (`boe-a-1979-23709`). The first wording of article 25 of the Government Act writes the words without a hyphen and was found by reading the Act. In twelve other norms every line they name cites decree-laws by their number, their date or their subject.
- `disposiciones legislativas provisionales`, `extraordinaria y urgente necesidad`, `ordenamiento de las instituciones básicas`, `Derecho electoral general` and `régimen de las Comunidades Autónomas` name article 86 of the Constitution alone.
- `convalid` names, on decree-laws, article 86 of the Constitution, article 151 of the Standing Orders of the Congress and article 48 of the Standing Orders of the Senate (`boe-a-1994-10830`); its other hits, in the Civil Code, the Penal Code, article 94 of the Organic Law of the Constitutional Court, article 58 of the organic law on the judiciary, the Workers' Statute and the law on the military career, are on marriages, void acts, defects of procedure, agreements on telecommunications, studies and dismissal.
- `como proyectos de ley` names article 86 of the Constitution, articles 130 and 151 of the Standing Orders of the Congress and article 48 of the Standing Orders of the Senate.
- `legislación de urgencia` and `decretos con fuerza` name nothing.
- `decreto` in the organic law on the states of alarm, exception and siege names its articles 6, 8, 11, 14 and 15, each on the decree that declares, changes or ends a state. None gives the Government a power to make a measure with the force of an act, and none changes article 86.

These were read in full: articles 62, 64, 66, 73, 78, 79, 81, 82, 86, 91, 97, 98 and 116 of the Constitution and its final provision; articles 56 to 59, 78, 79, 90 and 151 of the Standing Orders of the Congress, in each wording the mirror holds, with their repealing provision and first final provision; articles 5, 21, 24 and 25 of the Government Act; articles 27 and 28 of the Organic Law of the Constitutional Court; and article 48 of the Standing Orders of the Senate in its three wordings. Articles 23 and 26 of the Government Act and article 134 of the Constitution were read at the lines the searches named.

## Provisions found

Of the Constitution, in the wording in force from 29 December 1978, in Castilian. The mirror holds no other wording of any of them.

- Article 86.1: «En caso de extraordinaria y urgente necesidad, el Gobierno podrá dictar disposiciones legislativas provisionales que tomarán la forma de Decretos-leyes y que no podrán afectar al ordenamiento de las instituciones básicas del Estado, a los derechos, deberes y libertades de los ciudadanos regulados en el Título I, al régimen de las Comunidades Autónomas ni al Derecho electoral general.» Who makes a decree-law, and what it may not affect. The condition of need is one the topic leaves out.
- Article 86.2: «Los Decretos-leyes deberán ser inmediatamente sometidos a debate y votación de totalidad al Congreso de los Diputados, convocado al efecto si no estuviere reunido, en el plazo de los treinta días siguientes a su promulgación. El Congreso habrá de pronunciarse expresamente dentro de dicho plazo sobre su convalidación o derogación, para lo cual el Reglamento establecerá un procedimiento especial y sumario.» The approval: the Congress alone, within thirty days that the text does not qualify. The text puts a duty to vote in time and says nothing of what follows when the thirty days pass without a vote.
- Article 86.3: «Durante el plazo establecido en el apartado anterior, las Cortes podrán tramitarlos como proyectos de ley por el procedimiento de urgencia.» A bill that the Cortes may take up; it is not an approval the decree-law needs.
- Article 79.1: «Para adoptar acuerdos, las Cámaras deben estar reunidas reglamentariamente y con asistencia de la mayoría de sus miembros.» Article 79.2: the agreements «deberán ser aprobados por la mayoría de los miembros presentes, sin perjuicio de las mayorías especiales que establezcan la Constitución o las leyes orgánicas». Article 86 sets no special majority, so the vote is the ordinary one.
- Article 78.2: the standing committees have, among their functions, «la de asumir las facultades que correspondan a las Cámaras, de acuerdo con los artículos 86 y 116, en caso de que éstas hubieren sido disueltas o hubiere expirado su mandato». Article 78.1 gives each a minimum of twenty-one members.
- Article 62 f): it belongs to the King to «Expedir los decretos acordados en el Consejo de Ministros». Article 64.1: «Los actos del Rey serán refrendados por el Presidente del Gobierno y, en su caso, por los Ministros competentes.»
- Article 81.1: «Son leyes orgánicas las relativas al desarrollo de los derechos fundamentales y de las libertades públicas, las que aprueben los Estatutos de Autonomía y el régimen electoral general y las demás previstas en la Constitución.» A reservation for another kind of law, which article 86 does not name.
- Article 116: the states of alarm, exception and siege. It gives no power to make decree-laws and changes none; its paragraph 5 keeps the Congress from being dissolved while a state is declared.
- The final provision: the Constitution comes into force on the day of its publication, 29 December 1978 in the mirror's record, which is the cell's first day in `cell.toml`.

Of the Standing Orders of the Congress, in force from 24 February 1982 by their first final provision and the mirror's record:

- Article 151.1, in both wordings: «El debate y votación sobre la convalidación o derogación de un Real Decreto-ley se realizará en el Pleno de la Cámara o de la Diputación Permanente, antes de transcurrir los treinta días siguientes a su promulgación, de conformidad con lo establecido en el artículo 86. 2, de la Constitución.» It restates the thirty days from the Constitution. Article 151.3: «los votos afirmativos se entenderán favorables a la convalidación y los negativos favorables a la derogación». Articles 151.4 and 151.5 are on taking a validated decree-law up as a bill. The wording of 31 July 2025 changes paragraph 4 alone.
- Article 57, in both wordings: in the cases of dissolution or expiry of the term, the standing committee is to «Asumir todas las facultades que en relación con los Decretos-leyes atribuye al Congreso de los Diputados el artículo 86 de la Constitución». Article 58: «Será aplicable a las sesiones de la Diputación Permanente y a su funcionamiento lo establecido para el Pleno en el presente Reglamento.»
- Article 78.1: «Para adoptar acuerdos, la Cámara y sus órganos deberán estar reunidos reglamentariamente y con asistencia de la mayoría de sus miembros.» Article 79.1, in its three wordings: «Los acuerdos, para ser válidos, deberán ser aprobados por la mayoría simple de los miembros presentes del órgano correspondiente». They restate article 79 of the Constitution and carry it to the Congress's bodies, the standing committee among them.
- Article 90.1: «Salvo disposición en contrario, los plazos señalados por días en este Reglamento se computarán en días hábiles». Article 90.2 leaves out of the count the periods in which the Congress holds no sessions. Article 151.1 gives the thirty days as the Constitution's own.
- The repealing provision: «Queda derogado el Reglamento provisional del Congreso de los Diputados de 13 de octubre de 1977». The mirror does not hold those provisional standing orders.

Of other norms:

- Government Act, article 5.1 c), from 18 December 1997: it belongs to the Council of Ministers to «Aprobar los Reales Decretos-Leyes y los Reales Decretos Legislativos». The wordings of 2 October 2016 and 3 April 2025 write «Aprobar los Reales Decretos-leyes y los Reales Decretos Legislativos».
- Government Act, article 25 a) in the first wording and article 24.1 a) from 2 October 2016: the decisions that approve the norms of articles 82 and 86 of the Constitution take the form of «Reales Decretos Legislativos» and Royal Decree-laws. Article 26.11, from 2 October 2016: the procedure for drafting norms «no será de aplicación para la tramitación y aprobación de decretos-leyes», save a short report and four of its paragraphs.
- Organic Law of the Constitutional Court, article 28.2, from 25 October 1979: the Court may declare unconstitutional «por infracción del artículo ochenta y uno de la Constitución los preceptos de un Decreto-ley, Decreto legislativo, Ley que no haya sido aprobada con el carácter de orgánica o norma legislativa de una Comunidad Autónoma» that regulate matters kept for an organic law.
- Standing Orders of the Senate, article 48.2 b), from 15 November 2025: once the Cortes are dissolved the Senate's standing committee is to «tramitar como proyectos de ley decretos convalidados por el Congreso de los Diputados si así se hubiera acordado por dicha Cámara». It is on the bill of article 86.3, after the Congress has validated.

Read and not listed: article 82 of the Constitution, on delegated legislation, which the topic leaves out; its articles 66, 73, 91, 97 and 98, on the Cortes, their sessions, the King's assent to acts and the Government; articles 56 and 59 of the Standing Orders of the Congress, on the standing committee's members and its report; article 21 of the Government Act, on an acting Government, which names no limit on decree-laws; article 27 of the Organic Law of the Constitutional Court, which lists what the Court may review; and the organic law on the states of alarm, exception and siege.

## Points the text leaves open

- Whether the King's issuing is a step. Article 86.1 names the Government alone as the maker. Article 62 f) has the King issue «los decretos acordados en el Consejo de Ministros», and no text in the mirror says in so many words that a decree-law is one of them; the Government Act calls it a Royal Decree-law. By the convention that an act the text obliges a body to do is not a step, the cases take the making as one decision of the Government.
- What follows thirty days without a vote. Article 86.2 says that the Congress «habrá de pronunciarse expresamente dentro de dicho plazo», and neither it nor article 151 of the Standing Orders says what becomes of a decree-law the Congress has not voted on in time. The cases take the lapse as `unstated`, Core's word for a duty to act in time with no stated consequence, and one case alone pins it.
- How the thirty days are counted. The Constitution does not qualify them. Article 151.1 of the Standing Orders gives them «de conformidad con lo establecido en el artículo 86. 2, de la Constitución», and article 90.1 counts the periods of the Standing Orders in working days «Salvo disposición en contrario». By the convention on a period that a lower text restates, the cases take days that are neither calendar nor working days.
- The duties of Title I. Article 86.1 keeps from a decree-law «los derechos, deberes y libertades de los ciudadanos regulados en el Título I». Core's list holds rights and freedoms and holds no duties. The topic's own example of such a state counts four matters; the assignment's convention makes a matter Core does not hold an `other` in the text's words. The case on matters holds for the four of Core's list alone and for the four with the duties as a fifth, named `deberes de los ciudadanos regulados en el Título I`, which is the reader's own cut of the text's words and not a run of them. A cell that names the duties in other words of the text would fail the case on the name alone.
- Article 28.2 of the Organic Law of the Constitutional Court names the decree-law among the measures that may not regulate what is kept for an organic law. It names every measure that is not an organic law, so the reader took it as the reservation the topic leaves out, not as a limit on decrees, and the cases add no matter for it.
- Who votes once the Congress is dissolved, and by what majority. Article 78.2 of the Constitution and article 57 of the Standing Orders pass the power to the standing committee, and from 24 February 1982 articles 58, 78.1 and 79.1 of the Standing Orders give it the plenary's rules. Before that day the mirror holds no text on how the standing committee votes, and article 79 of the Constitution speaks of «las Cámaras». No case names the standing committee or pins its majority: the cases say only that the approval then differs from the standard one and keeps the thirty days in 2026.
- The time before 24 February 1982. The Constitution's own articles 86.2 and 79 give the deadline, the body and the majority, and the cases take the answer as determined on them from 29 December 1978. Article 86.2 leaves «un procedimiento especial y sumario» to the Standing Orders, and the provisional standing orders of 1977 are not in the mirror.

## Cases

Fifteen cases, written from the text alone and committed with the provisions before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. Each case pins one point on one day, save the one on dissolution's effect on the maker and the matters, which is one point about two parts of the answer.

- The making, three cases: one decision of the Government on 29 December 1978, on 18 December 1997, the first day of the Government Act, and in December 2026.
- The matters, two cases: on the first day the list is every matter but the basic institutions, rights, the regions and electoral law, with or without the duties as a fifth; in 2026 it is the list of the first day.
- The approval, six cases: in 2026 the answer holds a deadline of thirty unqualified days; it holds a vote of the Congress by more than half of the members present with a quorum of more than half of all members; it is those two steps and no other, whatever the lapse; and the lapse is `unstated`. The same vote is in the answer on the first day and on 24 February 1982.
- Dissolution, three cases, in 2026: the maker and the matters stay as they were, the approval is not the standard one, and it keeps the deadline of thirty days.
- The day before the Constitution was published is outside the cell's coverage.

No case says that the answer leaves nothing open, and none looks at the name of a branch.

## After the encoding was read

All fifteen cases hold, and they are in `Cases.lean` as they were written. Nothing in the cases changed after the encoding was read.

## Mismatches

None.

The cell answers, in both of its versions, one decision of the Government; every matter but the basic institutions, rights, the duties of Title I as an `other`, the regions and elections; and a deadline of thirty days as the text counts them, with the lapse `unstated`, then a vote of the Congress by more than half of the members present with a quorum of more than half of all members. Its exception for a dissolved Congress keeps the maker and the matters and, from 24 February 1982, has the standing committee vote by the same majority and quorum within the same thirty days. The reader's cases expected the same. The cell names the duties `deberes de los ciudadanos regulados en el Título I`, the same cut of the text's words as the reader's, so the case on matters holds on its second form.

On the points the reader's notes left open, the cell's notes come to the same view and give the same reasons: the King's issuing under article 62 f) is an act the text obliges and not a step; article 86.2 puts a duty to decide in time and says nothing of what follows; the thirty days are the Constitution's, and article 90.1 of the Standing Orders is quoted and not taken as their count; the duties are not read through to taxation or defence; and the reservation for organic laws, with article 28.2 of the Organic Law of the Constitutional Court, binds every measure that is not an organic law and is left out, as the topic says.

Two things the cell answers that no case of the reader's pins:

- Before 24 February 1982, with the Congress dissolved, the cell answers the approval as undetermined, with a `gap` blocker that names the provisional standing orders of 13 October 1977. The reader's notes left the same time open for the same reason, and the reader wrote no case on a dissolved Congress before that day.
- The standing committee is `other` with the name `Diputación Permanente`, and its vote is more than half of the members present with a quorum of more than half of all its members. The reader's notes said that no case names the standing committee or pins its majority. The cell's own case `the_standing_committee_votes_within_thirty_days` pins both.

## Provisions that only one side found

The cell cites eight quotes from five snapshots: articles 78, 79 and 86 of the Constitution and articles 78 and 79 of the Standing Orders of the Congress in their wording of 1982. The reader listed all five. The reader alone listed twenty-three more, and `review.toml` says of each why it bears on the rule or does not: articles 62, 64, 81 and 116 of the Constitution and its final provision; articles 57, 58, 90 and 151 of the Standing Orders, their repealing provision and first final provision, and the later wordings of articles 57, 79 and 151; article 5 of the Government Act in three wordings, its article 25 in the first, and its articles 24 and 26 from 2016; article 28 of the Organic Law of the Constitutional Court; and article 48 of the Standing Orders of the Senate from 2025.

The cell's notes say what each of them says and come to the same view, but for three. They do not name article 64 of the Constitution, which the answer does not need. They do not name the wordings of 2016 and 2025 of article 5 of the Government Act, which keep paragraph 1 c). And they do not name article 58 of the Standing Orders of the Congress, «Será aplicable a las sesiones de la Diputación Permanente y a su funcionamiento lo establecido para el Pleno en el presente Reglamento»: the cell rests the standing committee's majority and quorum on articles 79.1 and 78.1, whose words «del órgano correspondiente» and «la Cámara y sus órganos» reach it, and article 58 leads to the same majority and quorum by another way. No provision that the cell cites is missing from the reader's list.

The cell's notes also read what the reader did not list: article 78.3 of the Constitution, on the standing committees after the term ends; the articles of the Constitution that leave something to an organic law; the articles of Title I that set duties; article 21 of the Government Act, which the reader read and did not list; its article 23; and the provisions on counting days in the Senate's Standing Orders, the Civil Code, the organic law on the judiciary and the Organic Law of the Constitutional Court.

## Citations

Each of the cell's eight quotes was searched for, whole, in its snapshot at the pinned commit `a23bcefb8931`, and each is there once:

- `a86`: article 86.1 of the Constitution, whole. It supports the Government as the maker and the five matters.
- `a86vote`: the first sentence of article 86.2. It supports the Congress as the body that votes and the thirty days.
- `a86decide`: the second sentence of article 86.2, up to «derogación». It supports the duty to decide in time, with no words on what follows.
- `a79quorum`: article 79.1, whole. It supports the quorum of more than half of the members.
- `a79majority`: article 79.2, up to «presentes». It supports the majority of the members present.
- `a78`: the words of article 78.2 on the powers under articles 86 and 116. They support the exception for a dissolved Congress.
- `rc79`: article 79.1 of the Standing Orders of the Congress in its wording of 24 February 1982, up to «correspondiente». It supports the standing committee's majority. The same words are once in each of the wordings of 1 September 2011 and 31 July 2025, so the cell needs no later version, as its notes say.
- `rc78`: article 78.1 of the Standing Orders in its only wording, whole. It supports the standing committee's quorum.

The searches that the cell's notes report were run again at `a23bcefb8931` in all 28 norms. `decreto-ley`, `decretos-leyes`, `decreto ley`, `decretos leyes`, `convalida`, `fuerza de ley` and `legislación delegada` name the provisions the notes list. Of the terms on counting days, `plazos señalados por días` names article 90 of the Standing Orders of the Congress and article 5 of the Civil Code alone, `días naturales` names article 90 of the Constitution alone among its articles, and article 69.2 of the Standing Orders of the Senate in its wording of 15 November 2025 says what the notes say of Saturdays. `ley orgánica` and `leyes orgánicas` in the Constitution name the articles and provisions the notes list, and its repealing provision besides. The words on duties name, in articles 10 to 55, the articles the notes list and articles 17, 22, 36, 50, 52 and 53. The hits of the terms on counting days in the other norms, the repealing provision and those six articles were not read one by one.

## The mutation check

`owl review --mutants` found nine places to change and made eight changes, the most it makes for one cell. All eight were caught:

- the half of the majority of the members present, numerator one up: caught;
- the half of the quorum, numerator one up: caught;
- the condition of the exception before 24 February 1982, negated: caught;
- the condition of the exception from 24 February 1982, negated: caught;
- the thirty days of the standing committee, one up: caught;
- the cell's first day, 29 December 1978, one day later: caught;
- the thirty days of the first version, one up: caught;
- the first day of the second version, 24 February 1982, one day later: caught.

The ninth place, the thirty days of the standard answer from 24 February 1982, was not changed.

This review's cases alone were then run against copies of the encoding in a folder outside the checkout, each with one of these changes. They do not notice two of the eight: the thirty days of the first version one up, since no case of the reader's pins the deadline before 24 February 1982, and the first day of the second version one day later, since the standard answer is the same on both sides of that day. The cell's own cases `first_day_is_covered` and `the_standing_orders_from_24_february_1982` pin them. The reader's cases notice the change at the ninth place, in `congress_has_thirty_unqualified_days`.

## Not checked

- The quotes against the official editions of the Boletín Oficial del Estado and of the bulletin of the Cortes Generales. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The day the Standing Orders of the Congress came into force. Their first final provision gives the day of their publication in the bulletin of the Cortes Generales, which the mirror does not hold; the mirror's record of the norm gives 24 February 1982 as the first day in force and 5 March 1982 as the day of publication in the official gazette.
- The provisional standing orders of the Congress of 13 October 1977, in force until the Standing Orders of 1982 repealed them. The mirror does not hold them, so what they said of the vote on a decree-law, in the Congress or in its standing committee, could not be read.
- What follows thirty days without a vote, beyond the text. The cell and the reader both answer `unstated` on the words of article 86.2; what the courts have made of a decree-law the Congress did not vote on in time is unwritten law, which neither read.
- That the mirror's chain of wordings of each provision is complete.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Fable 5.2, from the same account: two models of one family, which is the weaker case of a dual-model reading. The reader knew the five cited provisions and the fact of dissolution from `cell.toml` and `Local.lean` before the search, and the conventions from the assignment, among them the two that settle the vote's majority and the naming of a matter Core's list does not hold.
