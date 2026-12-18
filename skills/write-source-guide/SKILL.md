---
name: write-source-guide
description: Write the source guide, SOURCES.md, for a jurisdiction that has none, and propose its publishers. Use when a cell's jurisdiction has no SOURCES.md; no cell there merges before the guide.
---

# Write a source guide

## When to use it

A jurisdiction's folder under `OWL/World/` has a `jurisdiction.toml` but no `SOURCES.md`. The source guide says who publishes the jurisdiction's law, how its texts are cut into provisions, and how a cell cites them. It is a pull request of the kind "Source guide", which a steward or a maintainer reviews, and no cell of the jurisdiction merges before it. It is the second step of [open-country](../open-country/SKILL.md), which says what comes before and after it. Run steps 1 to 3 of [start-here](../start-here/SKILL.md) first, if you have not, then make a branch from `main` as its step 8 says, such as `guide/FR`: there is no cell to choose or claim.

## Steps

1. Read the jurisdiction's `jurisdiction.toml` and the worked guides: `OWL/World/ES/SOURCES.md`, of a real country, and `OWL/World/ZZ/SOURCES.md` and `OWL/World/ZZ/Harbour/SOURCES.md`, of places that are invented, as they say.

2. Make `SOURCES.md` in the jurisdiction's folder from the template, and write it:

   ```sh
   owl new-guide <jurisdiction id>
   ```

   It fills in the publishers, languages and calendar that `jurisdiction.toml` records, which for a jurisdiction not opened yet are empty, and puts a line that starts with "Write" wherever you have to write: replace each, and write the languages and the calendar in the guide whatever the file records. The checklist of the pull request template, `.github/PULL_REQUEST_TEMPLATE/source-guide.md`, says what the guide records:
   - the publishers, which of them is authoritative, the patterns of their links, and how to get a permanent dated link;
   - whether the text on their pages is the authentic one, and whether the pages give a provision as amended or only as enacted;
   - what the pages say of the day each wording came into force. The text mirror dates a wording by that day, or, where the publisher gives none, by the day it was first retrieved;
   - the citation form, and how to turn it into a provision id, such as `wage-act/3`. An id starts with a letter, its levels are lower-case letters and digits with single hyphens or dots between them, and a provision is stored at one level, so that a citation of a paragraph names its section ([the mirror's contract](https://github.com/lefttocodify/open-world-texts/blob/main/schemas/README.md#where-files-live));
   - the authentic languages, the calendar in use, and the licence class of the texts: `open` where the publisher's terms let the mirror hold the full text, and `restricted` otherwise. The mirror imports no restricted text yet.

   Write only what the publishers' own pages show, and say what you could not find out.

3. If a publisher is missing from `jurisdiction.toml`, add it under `[[publishers]]`, with the fields of the contract `jurisdiction/1` ([tools/schemas/README.md](../../tools/schemas/README.md#jurisdiction1-the-jurisdiction-registry)). The official publisher comes first, with `tier = "official"`. A secondary publisher, with `tier = "secondary"`, holds copies of official texts, and the text mirror takes a text from it only where the official publisher's own file cannot be had, live or in a web archive's capture, as [the mirror's rule](https://github.com/lefttocodify/open-world-texts/blob/main/schemas/README.md#a-text-from-a-secondary-publisher) says. For each secondary publisher, the guide records what may be taken from it and how far to trust it, as [Cuba's](../../OWL/World/CU/SOURCES.md) does for Legalis. `owl check` reads every text the pinned mirror holds against these publishers: each is on a domain of its publisher, under its licence, at a tier that fits it. Each publisher's `licence` is an id that the pinned text mirror accepts, or `owl check` fails the entry: [open-country](../open-country/SKILL.md) step 2 says how to list those ids, and what to do where the publisher's terms are not among them. Take out the line `publishers = []` and write the table at the end of the file, since in TOML every key after a table's heading belongs to that table. Change nothing else in that file: the scope check allows only the publishers, and a maintainer records the languages and the calendar once the guide is reviewed.

4. Check and commit, signed off, with a trailer that names the model ([docs/style.md](../../docs/style.md#the-message)):

   ```sh
   git add OWL/World/<folder>/SOURCES.md OWL/World/<folder>/jurisdiction.toml
   uvx --python 3.12 pre-commit run --all-files
   git commit -s
   owl check --kind source-guide
   ```

5. Open the pull request as a draft:

   ```sh
   owl submit --kind source-guide --title "docs(<jurisdiction id>): add the source guide"
   ```

   It pushes the branch and opens the pull request with the template `.github/PULL_REQUEST_TEMPLATE/source-guide.md`, its first line `# Source guide` and the jurisdiction id filled in. Fill in the sections it leaves, the publishers and the licence class, with `gh pr edit <number> --repo lefttocodify/open-world-laws --body-file <file>`.

6. Watch its checks as [write-cases](../write-cases/SKILL.md) step 7 says, then stop, and tell the account's owner that the draft is open. A person reviews the guide before any cell there can merge.

## Done when

The draft pull request is open, its description starts with the line `# Source guide`, and `owl check --kind source-guide` shows no failure on its commits.
