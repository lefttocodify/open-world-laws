---
name: open-country
description: Open a country, or another registered jurisdiction, that has no source guide yet, so that its cells can be written - check its registry entry, write its source guide and propose its publishers, bring in the first texts, and write the first cell, stopping at each pull request. Use when the person wants to open a country, when owl next or a refused claim says that a country has to be opened first, or when start-here finds no SOURCES.md in the jurisdiction's folder or no text of the jurisdiction in the text mirror.
---

# Open a country

## When to use it

A jurisdiction's folder under `OWL/World/` holds a `jurisdiction.toml`, but it has no `SOURCES.md`, or the text mirror holds no text of the jurisdiction, so no cell there can be written yet. Every entry of ISO 3166-1 has a folder, and most have no `SOURCES.md` yet. Opening it takes four steps, in this order, and each ends at a pull request that a person reviews:

1. check the registry entry;
2. write the source guide, and propose the publishers;
3. bring in the first texts the first cells need;
4. write the first cell.

Run steps 1 to 3 of [start-here](../start-here/SKILL.md) first, up to `owl setup`, if you have not. A place below a country, such as a state or a city, with no folder at all needs a registry entry first: [add-jurisdiction](../add-jurisdiction/SKILL.md). [docs/points.md](../../docs/points.md#what-earns-points) says what each step earns: a jurisdiction's first source guide, each provision brought into the text mirror, a publisher's importer, and the jurisdiction's first done cell.

`main` shows which step comes next:

- no `SOURCES.md`: step 1, then step 2;
- a `SOURCES.md`, and `publishers` empty in `jurisdiction.toml`: a maintainer has still to record a publisher, and no cell there can be claimed until then, so tell the person, and stop;
- a publisher there, and no folder of the jurisdiction in the text mirror at the pinned commit, as step 2 of [find-sources](../find-sources/SKILL.md) lists it: step 3;
- texts there: step 4.

Someone else may have a step open already. Look before you start one, here with France's id:

```sh
gh pr list --repo lefttocodify/open-world-laws --label "kind: source guide"
gh issue list --repo lefttocodify/open-world-texts --label "source request" --search "FR in:title"
```

The first lists the source guides that wait for a review, each titled with its jurisdiction's id, and the second the texts of one jurisdiction that someone has asked for. Do not do again what someone has open: tell the person, who can wait for it or choose another country.

Stop at each pull request: open it as a draft, and never mark it ready for review. Ask the person to read it and mark it ready, since nothing merges while it is a draft, and tell them what is merged, what waits for a maintainer, and which cell they can write now, if any. While [CONTRIBUTING.md](../../CONTRIBUTING.md) says that the project is being set up, do each step on a branch, run its checks, and stop before opening its pull request, as for a cell.

## Steps

1. **Check the registry entry.** Read the folder's `jurisdiction.toml`, under the contract `jurisdiction/1` ([tools/schemas/README.md](../../tools/schemas/README.md#jurisdiction1-the-jurisdiction-registry)). The countries' entries were seeded from Wikidata.
   - `own_law = false` marks a place with no written law of its own, such as an uninhabited territory: it has no cells, and there is nothing to open.
   - `blocked` lists the topics that no source the mirror can import covers yet; their cells cannot be claimed.
   - `publishers`, `languages` and `calendar` are empty until the source guide records them. Its pull request may add the publishers and nothing else in the file: a maintainer records the languages and the calendar, in a commit of their own, once the guide is reviewed.
   - Maintainers change the entries of ISO 3166-1. Where the name or another field is wrong, say so to the person, for an issue; do not change it in this path.

2. **Write the source guide, and propose the publishers**, as [write-source-guide](../write-source-guide/SKILL.md) says, from the publishers' own pages. Each publisher entry names the licence of the publisher's terms by an id that the text mirror defines in its `tools/licences.toml`, which only the mirror's maintainers change, and `owl check` fails an entry whose licence the pinned mirror does not accept. The pinned mirror's manifest lists the ids it accepts:

   ```sh
   mirror=$(owl mirror)
   commit=$(sed -n 's/^commit = "\(.*\)"/\1/p' texts-pin.toml)
   git --git-dir "$mirror" show "$commit:manifest.json" | python3 -c 'import json, sys; [print(item["licence"], item["licence_class"]) for item in json.load(sys.stdin)["licences"]]'
   ```

   Where the publisher's terms are among them, add the publisher under `[[publishers]]`. Where they are not, or you are in doubt, as where a licence of the publisher's own takes in one of them, leave `publishers` as it is, and propose the publisher in the pull request's "Publishers" section, with the passage of its terms in "Licence class": a maintainer of the text mirror records the licence there, and then the publisher here. Stop once the draft is open. A steward or a maintainer reviews the guide, and no cell of the jurisdiction merges before it.

3. **Bring in the first texts.** No cell can quote a text until the text mirror holds it and `texts-pin.toml` on `main` pins a commit that holds it. Choose the first cells with `owl next --jurisdiction <id>`, and find, on the publishers' own sites, the provisions their topics need: the topic's module says what the question turns on, and [find-sources](../find-sources/SKILL.md) what a cell rests on. There are two ways to bring them in:
   - **Ask for them**, for a first few provisions of a few norms. Once a publisher is in `jurisdiction.toml` on `main`, ask for each text with `owl request-source <id> <link>`, as [find-sources](../find-sources/SKILL.md) step 7 says. The text mirror's own [CONTRIBUTING.md](https://github.com/lefttocodify/open-world-texts/blob/main/CONTRIBUTING.md) says what follows: a maintainer checks the link and the publisher's terms, and imports the text by hand where no importer reads the publisher's pages, in a pull request of the mirror that links back to the request. A maintainer then moves the pin in this repository.
   - **Write an importer** for the publisher, where the first cells need many norms, or every version of a norm by its days, and the publisher documents its pages. It is a pull request of the text mirror's own, with its checks, as [its importer skill](https://github.com/lefttocodify/open-world-texts/blob/main/tools/importer/SKILL.md) says: an adapter that reads the publisher's pages as the publisher's documentation describes them, tested on real raw copies kept as fixtures. A maintainer reviews it, merges it and runs it, and the requests for texts then go through it.

   Choose by what the first cells need: ask while that is a few provisions, and write an importer when it is more than a maintainer can bring in by hand, or when the cells will need each new version as the publisher makes it. Stop once the requests are sent, or the importer's draft is open. While the texts wait, no cell there can be written.

4. **Write the first cell**, once the guide, a publisher and the texts its topic needs are on `main`: follow [start-here](../start-here/SKILL.md) from step 4, then [find-sources](../find-sources/SKILL.md), [encode-cell](../encode-cell/SKILL.md) and [write-cases](../write-cases/SKILL.md). A part of the answer that waits for a text the mirror does not hold yet is a gap that names it.

## Done when

Each step's pull request is open as a draft, or its work is committed on a branch while the project is being set up, and the person knows:

- what is merged: the source guide, the publishers, the texts at the pin, the importer;
- what waits for a maintainer: the guide's review, the licence and the publishers, the languages and the calendar, each import and the pin's move, the importer's review, merge and run;
- which cell they can write now: one whose topic's texts the pin holds, from `owl next --jurisdiction <id>`, or none yet, and what it waits for.
