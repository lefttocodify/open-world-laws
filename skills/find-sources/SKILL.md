---
name: find-sources
description: Find in the pinned text mirror every provision a cell's topic needs, record the searches that find nothing, and ask for any text that is missing. Use after start-here, before encode-cell.
---

# Find the sources

## When to use it

You have chosen a cell, read its topic's module and the jurisdiction's `SOURCES.md`, and need the provisions the cell will cite. The words a cell quotes come only from the text mirror at the pinned commit: never from memory, from a publisher's site or from a translation. A search for a rule may read a publisher's own site as well as the mirror, since the site holds texts the mirror does not; step 6 says how to record where a search was made.

## Steps

1. Name the mirror and the pinned commit. The mirror is the folder that `owl setup` printed at the end of its line `text mirror`, such as `~/.cache/open-world-laws/texts/lefttocodify--open-world-texts.git`, or `/data/owl/texts/lefttocodify--open-world-texts.git` where `OWL_CACHE=/data/owl` is set. `owl mirror` prints it again without setting up; give it the same `--cache` if setup had one. It is a bare git repository, so it is read with git:

   ```sh
   mirror=$(owl mirror)
   commit=$(sed -n 's/^commit = "\(.*\)"/\1/p' texts-pin.toml)
   ```

2. List the jurisdiction's snapshots. Its folder in the mirror is its id with `--` in place of the slash, so `ZZ/harbour` is `ZZ--harbour`:

   ```sh
   git --git-dir "$mirror" ls-tree -r --name-only "$commit" -- ZZ--harbour/
   ```

   Each file is one provision in one version and one language: `ZZ--harbour/wage-bylaw/2@2026-07-01.en.md` is the provision `wage-bylaw/2` in the wording in force from 1 July 2026, in English. A wording from the gazette's first publication, which step 3 describes, is never called in force: its date is the norm's first day, for a wording that an amending norm printed, the day that norm gives for it, or for a corrected wording, the day the correction was published. Where the publisher does not say when a wording came into force, its date is the day the mirror first retrieved it, the `retrieved` of its front matter, and shows nothing of the days before: the notes say so.

3. Search the text for the words the topic's question and its exceptions turn on, and read every snapshot that may matter, in full:

   ```sh
   git --git-dir "$mirror" grep -n -i -e leave -e holiday "$commit" -- ZZ--harbour/
   git --git-dir "$mirror" show "$commit:ZZ--harbour/wage-bylaw/2@2026-07-01.en.md"
   ```

   Search more than one form of each word: a stem that catches its inflected forms, such as `jubila` for «jubilación» and «jubilados», and the other words a text uses for the same thing. A provision id is the publisher's own, and may spell a number in words: in Spain's electoral law, `ES/boe-a-1985-11672/`, article 122 is `acientoveintidos`, so search the file names for the words as well as the digits.

   Search too for every provision that answers the topic's question for some class of person or case, whether or not the standard answer rests on it: the classes the topic's module names, and every other class the texts give, as article 22.2 of Spain's Civil Code gives one year of residence to a widow or a ward beside a spouse. Search for the words of the answer itself, such as the period, the age or the rate, read each provision they find for the persons or cases it names, and read the whole of each article the cell will cite. Each class found is an exception of the cell ([AGENTS.md](../../AGENTS.md#hard-rules)), and the notes' "Searches" lists these searches, each with the classes it found, or none.

   The front matter, between the two `---` lines, gives the provision, the version, the language, whether the language is authentic, the status and the publisher's link. The text follows it. A provision of a higher tier, such as a national act that binds a city, is in that tier's folder, such as `ZZ/`.

   A file whose `status` is `not-held` is a marker. It has no title and no text, and says that the mirror holds no wording of the provision from its date until the provision's next version, or from its date on when it is the last version. The mirror writes one where the publisher's page does not say which wording was in force on those days. A marker ends the wording before it, as any later version does, but it is not a wording: nothing can be quoted from it.

   A file whose front matter gives `first_published: true` was cut from a norm as its official gazette first published it, not from a consolidated text. Its date is the norm's first day, and the mirror holds the wording until the provision's next version. That is a marker, from the day of the first later change that the publisher's record of the norm lists for the provision, or, in a text imported by hand, the wording that an amending norm printed. The later wording gives `first_published: true` too, its date is the day the amending norm gives for it, and its `url` and `gazette` lead to that norm's publication: `CU/goc-2019-406-ex5/articulo-127@2025-07-18.es.md` is one. After a marker from the norm's first day, the next version can also be a corrected wording, put together by hand: the text first published with the replacements that a correction of errors prints. It gives `first_published: true` too, its date is the day the correction was published, its `gazette` leads to the correction and its `url` to the norm's first publication. The remarks of the norm's cut entry, described below, say what was replaced, and list any words that differ from the printed page: do not quote those. Each such wording shows only this: from its date until the next version, the record lists no later change that names the provision. A change by a norm that does not name it, such as a later law's repeal of whatever opposes it, is not shown. So such a wording is called, in these words and no stronger ones, the wording "from the gazette's first publication, with any correction of errors; the publisher's record lists no later change naming the provision", and never the wording in force. The quote check labels it so wherever it names one, and gives a note, which fails nothing, for each one a cell cites.

   The mirror also records what its import left out of a norm, and why. A norm's record is the latest of its cut entries, under `manifest/<folder>/cuts/`, for the raw copy that the norm's latest norm entry names. It lists each provision left out whole, and each version left out, by the day the page gives it, with a reason: a version that gives no day, one that holds an image, a wording the page lists out of the order of the days, which a marker stands for, a first-published wording that a correction of errors corrected or a later change reached, which a marker from the day of the change stands for, and others. A snapshot of the same provision and day can still hold another wording. When a citation names a snapshot the mirror does not hold, or quotes words its snapshot does not have, the quote check says what the record lists, and when it names a marker, what the record lists on the marker's day. Nothing in a record can be cited. A provision left out that the cell's provisions refer to goes under "Left to a person", with the provisions that refer to it, as Spain's pension-age cell does for articles 209 to 211 of the General Social Security Act, which hold images.

   The norm entries, under `manifest/<folder>/norms/`, give each norm that the mirror's import recorded: its `title`, the days it is `dated`, `published` and `in_force_from`, the day it `ended`, if any, and its `status`. They record more norms than the mirror holds texts of, so search their titles for the laws that may bear on the topic. A norm that has no folder of snapshots is a text the mirror does not hold. The entries hold what the import recorded at the pin, not every norm the jurisdiction made:

   ```sh
   git --git-dir "$mirror" grep -h -i -e jubila "$commit" -- manifest/ES/norms/
   ```

4. Read what a consolidated text does not show. It gives each provision as amended, and not the amending norm's own provisions: its final, additional and transitional provisions, which may give a wording a first day of its own, keep an earlier rule for some cases, or set a schedule. The front matter's `gazette` names the gazette entry of the norm that made the wording; it is usually empty for an authentic text, whose norm is its `act`. For each wording the cell will rest on, look for that norm by its id, in the norm entries and among the folders: the wording of article 90 of Spain's VAT law dated 15 July 2012 names `BOE-A-2012-9364`, the Real Decreto-ley 20/2012. Where the mirror holds the norm, read its own provisions: [The day a wording starts](../../docs/cells.md#the-day-a-wording-starts) says what a clause that gives a day does to a version. Where it does not, the cell takes the mirror's days, and the notes say that the norm's own provisions were not read; where a text read shows that the norm gives the wording another day, the days between are a gap, and you ask for the norm, as step 7 says. Read too the repealing provisions of the later laws, which name the laws in force on the cell's earlier days, and what the texts say of the days before the first day the cell covers ([The first day the cell covers](../../docs/cells.md#the-first-day-the-cell-covers)).
   - A wording whose text is only a mark of repeal, such as «(Derogado)», ends the provision on the day before its date where the mirror does not hold the repealing law. The notes say so, and that the repealing law's own provisions, such as what it says of matters pending, were not read.
   - The publisher's wording can lag behind a repeal that a text in the mirror makes. The cell follows the repeal, as [Dated versions](../../docs/cells.md#dated-versions) says.
   - A fact read outside the mirror, such as in the official gazette, is never cited. The notes may say who read it and what it showed ([NOTES.md](../../docs/cells.md#notesmd)).

5. For each provision the cell will rest on, note the provision id, the version date and the language from the file name, and the exact words, copied from the text below the front matter. Copy them with a tool rather than by typing them again, since the quote check compares characters: Spain's minimum-wage decree of 2026 writes «1 221» with a narrow no-break space, and that of 2027 writes «1 286» with a plain space. Cite the wording in force on the first day of the rule's version, save where [The day a wording starts](../../docs/cells.md#the-day-a-wording-starts) gives the version another first day. Quote in the language the mirror holds the text in, and prefer an authentic one.

   A cell never cites a marker. On the days a marker covers, from its date until the provision's next version, the mirror records the wording as not held, and so it does for a version that the norm's record lists as left out. The norm's record (step 3) says why, with a reason, such as `out-of-order`, `corrected` or `changed`, and a remark. A version of the rule that cites the wording before a marker ends the day before the marker's date: the quote check flags one that runs on past it. The answer for the days the mirror records the wording as not held, or the part of it that rests on that wording, is `undetermined`, with a `gap` blocker that names the norm, the provision and the days. Say in `NOTES.md` that the mirror records the wording as not held on those days, with the record's reason. Do not ask for it with `owl request-source`: the mirror has tried it. The marker's `gazette` names the gazette issue of the change in force from its date.

6. Where the topic needs a rule that the texts do not give, decide which case it is, with the table in [AGENTS.md](../../AGENTS.md#outcomes-and-blockers) and what the topic's module says silence means:
   - the law is silent on the point, and the topic says silence is `noRule`: record each search in one line that says where it was made, what was read and the words searched for. A search of the text mirror names the jurisdiction's folder and the pinned commit: `text mirror, ZZ--harbour at 4fb00ed, every bylaw: annual, leave, holiday`. A search of a publisher's own site or database names it by its domain: `legislation.example.org, acts in force: annual leave, holiday`.
   - a text exists, or is known to exist, that the mirror lacks, such as a number missing from a series of bylaws, or the norm that made a wording, and that it does not record as not held, as step 5 says: ask for it, as in step 7. [A text the mirror does not hold](../../docs/cells.md#a-text-the-mirror-does-not-hold) says when it is a `gap`, which part and which days the gap covers, and how its words name the text. A text that might add to an answer that the texts held already give whole is not a gap: say in `NOTES.md` why it changes nothing. Nor is a text that nothing you read suggests bears on the topic, such as a bylaw known only by the number missing: name it in `NOTES.md` under "Left to a person". When in doubt, it is a gap.
   - the text leaves the point to a person, or unwritten law decides: that is a blocker, which [encode-cell](../encode-cell/SKILL.md) writes.

   Zedland and Harbour City are invented, and have no law beyond their texts in the mirror and no site. The domains in their cells' searches, such as `council.harbour.zz.example`, are part of the invention, so a new cell of theirs writes the mirror form. A law that their texts name and the mirror lacks is a gap, as anywhere, but there is nothing to ask for, and a number missing from the city's bylaws needs no line.

7. To ask for a missing text, see first whether someone has asked for it already. `gh issue list --repo lefttocodify/open-world-texts --label "source request" --state all --search "ES in:title"` lists the requests for Spain's texts, each titled with the norm it asks for. If nobody has, give the publisher's own page for it. The link must be on a domain of one of the jurisdiction's publishers in its `jurisdiction.toml`, and `SOURCES.md` gives the pattern of the publisher's links. Keep the quotes round it, since a shell reads a `?` or an `&` in it as its own. For example, for the Real Decreto-ley 6/2019, by its item in the gazette:

   ```sh
   owl request-source ES "https://www.boe.es/buscar/doc.php?id=BOE-A-2019-3244" \
     --norm "Real Decreto-ley 6/2019" --provisions "its transitional and final provisions" \
     --why "ES:labor.parental-leave"
   ```

   It is for a norm or a wording that the mirror has never tried, not for one it records as not held (step 5). It opens the text mirror's form, filled in, for the person to read and send; with `--no-browser` it prints the form's address. A cell cannot cite the text until it is in the mirror and `texts-pin.toml` pins a commit that holds it, so do not wait for it: encode the part of the answer that the missing text governs as a `gap` that names it, as step 6 says, and finish and submit the cell. Only where the whole answer, on every day, waits for texts that the mirror does not hold is there no cell to write yet: the texts go into the mirror first, and the cell is claimed after. Give up the claim with `owl release`, naming the texts it waits for as the reason, and choose another cell. The request's issue, in the text mirror's repository, shows when the text is imported. Once `texts-pin.toml` on `main` pins a commit that holds it, anyone may fill the gap with an amendment ([amend-cell](../amend-cell/SKILL.md)).

8. Write down what you found, to go into the cell's `NOTES.md`: each provision and what it says, each class of person or case that a provision answers differently and the answer it gives, each search and what it found, each point the text leaves open, and each decision the texts leave to you, which [Decide before you encode](../../docs/cells.md#decide-before-you-encode) lists.

## Done when

Every provision the topic's question, its exceptions and its versions need is found in the mirror at the pinned commit, with its id, version, language and exact words, and so is every provision that answers the question for some class of person or case, with the class and its answer; the norms that made the wordings the cell rests on have been read where the mirror holds them; every wording the mirror records as not held is a gap that names the norm, the provision and the days, with the record's reason in the notes; every point the law is silent on has its searches; and every missing text that the mirror has never tried has been asked for, and the part it governs is to be a gap. Go on with [encode-cell](../encode-cell/SKILL.md).
