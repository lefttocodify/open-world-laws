---
name: propose-topic
description: Propose a new topic, or a new version of one, as one new file in rfcs/. Use when a question should be asked of every jurisdiction and no topic in OWL/Topics/ asks it, or a topic's definition needs to change.
---

# Propose a topic

## When to use it

A question should be asked of every jurisdiction in the same shape, and no topic in `OWL/Topics/` asks it, or an existing topic's definition needs to change. Both need a proposal, as [GOVERNANCE.md](../../GOVERNANCE.md#proposals) says; so do a change to Core's public types and the other matters it lists.

## Steps

1. Read the topics that come nearest, in `OWL/Topics/`: each module's opening comment is its guide, and shows what a definition holds. Say in the proposal why none of them asks the question.

2. Run [start-here](../start-here/SKILL.md) up to the branch, with no cell to choose.

3. Write one new file, `rfcs/<name>.md`, whose name is lowercase letters, digits and hyphens. For a topic it gives the full definition, as [GOVERNANCE.md](../../GOVERNANCE.md#proposals) asks: the question, the answer type, the standard facts, what silence means, and a narrowing checklist where other laws can limit the headline answer. Say what version 1 leaves out, as the topics' modules do. Where the definition names classes of person or case whose answer differs, such as the spouses and refugees that cells encode as exceptions, word them as examples, not as the whole list: a cell has an exception for every class that a provision in the mirror answers differently, whether or not the cell cites it ([docs/cells.md](../../docs/cells.md#exceptions-on-local-facts-and-a-point-left-to-a-person)). Where the standard facts say what the standard person or case is not, end the list with words that cover any other class the law answers differently, so that the standard question is in no exception whatever a jurisdiction's classes are. Give no opinion on whether any law is good.

4. Check, commit and open the pull request as a draft, as in [write-cases](../write-cases/SKILL.md), with `owl check --kind proposal` and the template `.github/PULL_REQUEST_TEMPLATE/proposal.md`, whose first line is `# Proposal`. The pull request adds the one file and nothing else.

5. Stop, and tell the account's owner. The proposal stays open for comment for 14 days; then maintainers decide, with their reasons in writing. Once a topic is accepted, its module in `OWL/Topics/` is a maintenance pull request, which a maintainer reviews.

## Done when

The draft pull request adds one file in `rfcs/` with the full definition, and `owl check --kind proposal` shows no failure.
