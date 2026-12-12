---
name: add-jurisdiction
description: Add a state, city or other body below a registered jurisdiction to the registry, as a new jurisdiction.toml. Use when a body that issues written law of its own has no folder under OWL/World/.
---

# Add a jurisdiction

## When to use it

A place or body below an ISO 3166-1 entry, such as a state or a city, issues written law of its own and has no folder under `OWL/World/`. The registry entry says only that the body issues written law that can be cited, never anything about sovereignty or recognition. ISO 3166-1 entries are added by maintainers, and a jurisdiction outside ISO 3166-1, such as a union of states, needs a proposal ([propose-topic](../propose-topic/SKILL.md) gives the steps of a proposal).

## Steps

1. Ask the person to open an issue with the form "Request a jurisdiction", among the [issue forms](https://github.com/lefttocodify/open-world-laws/issues/new/choose). The pull request names that issue.

2. Run [start-here](../start-here/SKILL.md) up to the branch, with no cell to choose.

3. Choose the id: its ISO 3166-2 code, or that code (the country code where there is none), a slash and a lowercase slug, such as `US-WA/seattle`. The folder follows from the id: `US-WA/seattle` is `OWL/World/US/WA/Seattle/` ([tools/schemas/README.md](../../tools/schemas/README.md#jurisdiction1-the-jurisdiction-registry)). The jurisdiction above it must be registered already.

4. Write the folder's `jurisdiction.toml` under the contract `jurisdiction/1`, which says what each field means. `OWL/World/ZZ/Harbour/jurisdiction.toml` is a worked entry, of an invented city. Every key is present; a value not known yet is an empty string or an empty array, save `wikidata`, which is empty for an invented place only: take the item's id from its page on Wikidata, never from memory. Each relation, such as `part-of`, has a basis: a citation of the provision that states it, quoted from a snapshot in the text mirror, as [find-sources](../find-sources/SKILL.md) says. If the mirror lacks it, ask for it with `owl request-source` first.

5. Check, commit and open the pull request as a draft, as in [write-cases](../write-cases/SKILL.md), with `owl check --kind jurisdiction` and the template `.github/PULL_REQUEST_TEMPLATE/jurisdiction.md`, whose first line is `# Jurisdiction entry`. The pull request adds the one `jurisdiction.toml` and nothing else.

6. Stop, and tell the account's owner. A steward or a maintainer reviews the entry. The jurisdiction's source guide is a pull request of its own, after it: [write-source-guide](../write-source-guide/SKILL.md).

## Done when

The draft pull request adds one `jurisdiction.toml` below a registered jurisdiction, names the request issue, and shows no failure in `owl check --kind jurisdiction`.
