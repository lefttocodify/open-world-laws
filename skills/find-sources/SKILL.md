---
name: find-sources
description: Find in the pinned text mirror every provision a cell's topic needs, record the searches that find nothing, and ask for any text that is missing. Use after start-here, before encode-cell.
---

# Find the sources

## When to use it

You have chosen a cell, read its topic's module and the jurisdiction's `SOURCES.md`, and need the provisions the cell will cite. The words a cell quotes come only from the text mirror at the pinned commit: never from memory, from a publisher's site or from a translation. A search for a rule may read a publisher's own site as well as the mirror, since the site holds texts the mirror does not; step 5 says how to record where a search was made.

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

   Each file is one provision in one version and one language: `ZZ--harbour/wage-bylaw/2@2026-07-01.en.md` is the provision `wage-bylaw/2` in the wording in force from 1 July 2026, in English. A wording as first published, which step 3 describes, is never called in force: its date is the norm's first day.

3. Search the text for the words the topic's question and its exceptions turn on, and read every snapshot that may matter, in full:

   ```sh
   git --git-dir "$mirror" grep -n -i -e leave -e holiday "$commit" -- ZZ--harbour/
   git --git-dir "$mirror" show "$commit:ZZ--harbour/wage-bylaw/2@2026-07-01.en.md"
   ```

   The front matter, between the two `---` lines, gives the provision, the version, the language, whether the language is authentic, the status and the publisher's link. The text follows it. A provision of a higher tier, such as a national act that binds a city, is in that tier's folder, such as `ZZ/`.

   A file whose `status` is `not-held` is a marker. It has no title and no text, and says that the mirror holds no wording of the provision from its date until the provision's next version, or from its date on when it is the last version. The mirror writes one where the publisher's page does not say which wording was in force on those days. A marker ends the wording before it, as any later version does, but it is not a wording: nothing can be quoted from it.

   A file whose front matter ends with `first_published: true` was cut from a norm as its official gazette first published it, not from a consolidated text. Its date is the norm's first day, and the mirror holds the wording until the provision's next version, a marker from the day of the first later change that the publisher's record of the norm lists for it. It shows only that: on those days the record lists no later change that names the provision. A change by a norm that does not name it, such as a later law's repeal of whatever opposes it, is not shown. So such a wording is called, in these words and no stronger ones, the wording "as first published; the publisher's record lists no later change naming the provision", and never the wording in force. The quote check labels it so wherever it names one, and gives a note, which fails nothing, for each one a cell cites.

   The mirror also records what its import left out of a norm, and why. A norm's record is the latest of its cut entries, under `manifest/<folder>/cuts/`, for the raw copy that the norm's latest norm entry names. It lists each provision left out whole, and each version left out, by the day the page gives it, with a reason: a version that gives no day, one that holds an image, a wording the page lists out of the order of the days, which a marker stands for, a first-published wording that a correction of errors corrected or a later change reached, which a marker from the day of the change stands for, and others. A snapshot of the same provision and day can still hold another wording. When a citation names a snapshot the mirror does not hold, or quotes words its snapshot does not have, the quote check says what the record lists, and when it names a marker, what the record lists on the marker's day. Nothing in a record can be cited.

4. For each provision the cell will rest on, note the provision id, the version date and the language from the file name, and the exact words, copied from the text below the front matter. Cite the wording in force on the dates the rule's version covers. Quote in the language the mirror holds the text in, and prefer an authentic one.

   A cell never cites a marker. On the days a marker covers, from its date until the provision's next version, the mirror records the wording as not held, and so it does for a version that the norm's record lists as left out. The norm's record (step 3) says why, with a reason, such as `out-of-order`, `corrected` or `changed`, and a remark. A version of the rule that cites the wording before a marker ends the day before the marker's date: the quote check flags one that runs on past it. The answer for the days the mirror records the wording as not held is `undetermined`, with a `gap` blocker that names the norm, the provision and the days. Say in `NOTES.md` that the mirror records the wording as not held on those days, with the record's reason. Do not ask for it with `owl request-source`: the mirror has tried it. The marker's `gazette` names the gazette issue of the change in force from its date.

5. Where the topic needs a rule that the texts do not give, decide which case it is, with the table in [AGENTS.md](../../AGENTS.md#outcomes-and-blockers) and what the topic's module says silence means:
   - the law is silent on the point, and the topic says silence is `noRule`: record each search in one line that says where it was made, what was read and the words searched for. A search of the text mirror names the jurisdiction's folder and the pinned commit: `text mirror, ZZ--harbour at 4fb00ed, every bylaw: annual, leave, holiday`. A search of a publisher's own site or database names it by its domain: `legislation.example.org, acts in force: annual leave, holiday`. Zedland and Harbour City have no site: the domains in their cells' searches, such as `council.harbour.zz.example`, are part of the invention, so a new cell of theirs writes the mirror form.
   - a text exists, or is known to exist, that the mirror lacks, such as a number missing from a series of bylaws, and that it does not record as not held, as step 4 says: ask for it, as in step 6. If it may bear on the answer and cannot be had, the answer, or the part of it that the text may bear on, is `undetermined`, with a `gap` blocker that names the text. If nothing suggests that it bears on the topic, say so in `NOTES.md` under "Left to a person", which `owl submit` copies into the pull request's "What could not be checked". When in doubt, it is a gap.
   - the text leaves the point to a person, or unwritten law decides: that is a blocker, which [encode-cell](../encode-cell/SKILL.md) writes.

6. To ask for a missing text, give the publisher's own page for it. The link must be on a domain of one of the jurisdiction's publishers in its `jurisdiction.toml`:

   ```sh
   owl request-source ZZ/harbour https://council.harbour.zz.example/bylaws/2026/3 \
     --provisions "section 1" --why "ZZ/harbour:labor.parental-leave"
   ```

   It is for a norm or a wording that the mirror has never tried, not for one it records as not held (step 4). It opens the text mirror's form, filled in, for the person to send. A cell cannot cite the text until it is in the mirror and `texts-pin.toml` pins a commit that holds it. Until then, keep the claim active with a comment on its issue, or release it and say why.

7. Write down what you found, to go into the cell's `NOTES.md`: each provision and what it says, each search and what it found, and each point the text leaves open.

## Done when

Every provision the topic's question, its exceptions and its versions need is found in the mirror at the pinned commit, with its id, version, language and exact words; every wording the mirror records as not held is a gap that names the norm, the provision and the days, with the record's reason in the notes; every point the law is silent on has its searches; and every missing text that the mirror has never tried has been asked for. Go on with [encode-cell](../encode-cell/SKILL.md).
