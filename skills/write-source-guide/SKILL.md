---
name: write-source-guide
description: Write the source guide, SOURCES.md, for a jurisdiction that has none, and propose its publishers. Use when a cell's jurisdiction has no SOURCES.md; no cell there merges before the guide.
---

# Write a source guide

## When to use it

A jurisdiction's folder under `OWL/World/` has a `jurisdiction.toml` but no `SOURCES.md`. The source guide says who publishes the jurisdiction's law, how its texts are cut into provisions, and how a cell cites them. It is a pull request of the kind "Source guide", which a steward or a maintainer reviews, and no cell of the jurisdiction merges before it. Run [start-here](../start-here/SKILL.md) first, up to the branch.

## Steps

1. Read the two worked guides, `OWL/World/ZZ/SOURCES.md` and `OWL/World/ZZ/Harbour/SOURCES.md`, and the jurisdiction's `jurisdiction.toml`. The worked guides are of invented places; a real place's guide says nothing of the kind.

2. Make `SOURCES.md` in the jurisdiction's folder from the template, and write it:

   ```sh
   owl new-guide <jurisdiction id>
   ```

   It fills in the publishers, languages and calendar that `jurisdiction.toml` records, and puts a line that starts with "Write" wherever you have to write: replace each. The checklist of the pull request template, `.github/PULL_REQUEST_TEMPLATE/source-guide.md`, says what the guide records:
   - the publishers, the patterns of their links, and how to get a permanent dated link;
   - the citation form, and how to turn it into a provision id, such as `wage-act/3`;
   - the authentic languages, the calendar in use, and the licence class of the texts.

   Write only what the publishers' own pages show, and say what you could not find out.

3. If an official publisher is missing from `jurisdiction.toml`, add it under `[[publishers]]`, with the fields of the contract `jurisdiction/1` ([tools/schemas/README.md](../../tools/schemas/README.md#jurisdiction1-the-jurisdiction-registry)). Change nothing else in that file: the scope check allows only the publishers.

4. Check and commit, signed off, with a trailer that names the model ([docs/style.md](../../docs/style.md#the-message)):

   ```sh
   uvx --python 3.12 pre-commit run --all-files
   git add OWL/World/<folder>/SOURCES.md OWL/World/<folder>/jurisdiction.toml
   git commit -s
   owl check --kind source-guide
   ```

5. Open the pull request as a draft:

   ```sh
   owl submit --kind source-guide --title "docs(<jurisdiction id>): add the source guide"
   ```

   It pushes the branch and opens the pull request with the template `.github/PULL_REQUEST_TEMPLATE/source-guide.md`, its first line `# Source guide` and the jurisdiction id filled in. Fill in the sections it leaves, the publishers and the licence class, with `gh pr edit <number> --repo lefttocodify/open-world-laws --body-file <file>`.

6. Stop, and tell the account's owner that the draft is open. A person reviews the guide before any cell there can merge.

## Done when

The draft pull request is open, its description starts with the line `# Source guide`, and `owl check --kind source-guide` shows no failure on its commits.
