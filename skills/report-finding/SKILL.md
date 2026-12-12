---
name: report-finding
description: Report a conflict between tiers or a dead reference in the written law, shown by a theorem the Lean kernel checks, in OWL/Queries/. Use when merged cells show a problem in the law itself, not in an encoding.
---

# Report a finding

## When to use it

Merged cells show a problem in the written law itself: a lower tier's rule that breaks a higher tier's floor or ceiling, or a reference to a provision that does not exist. A finding states it as a theorem the kernel checks. To say that an encoding misreads its text, open a dispute instead, with the issue form "Dispute a cell".

## Steps

1. Ask the person to open an issue with the form "Report a finding", among the [issue forms](https://github.com/lefttocodify/open-world-laws/issues/new/choose): the cells and provisions involved, with their words quoted exactly. The pull request names that issue.

2. Run [start-here](../start-here/SKILL.md) up to the branch, with no cell to choose.

3. Write the theorem in a module under `OWL/Queries/`. `OWL/Queries/ZZ/MinimumWage.lean` is a worked query, over invented law: it places two cells, fills one cell's need from the other, and checks the city's rate against the national floor that the interaction record sets. Until the registry of cells is generated, a query imports the cells it needs, as that one does, and the topics; the lint holds it to the rules for Core and the topics, not those for cells ([docs/lint.md](../../docs/lint.md#the-rules-for-core-the-topics-and-the-queries)).

4. Stage the module, so that the style kit reads it, and run the checks:

   ```sh
   git add OWL/Queries/<your module>
   lake exe owl-audit lint
   lake build --wfail
   lake exe owl-audit axioms
   uvx --python 3.12 pre-commit run --all-files
   ```

   The axiom audit confirms that the theorem rests on no axiom beyond `propext`, `Classical.choice` and `Quot.sound`.

5. Commit and open the pull request as a draft, as in [write-cases](../write-cases/SKILL.md), with `owl check --kind finding` and the template `.github/PULL_REQUEST_TEMPLATE/finding.md`, whose first line is `# Finding`. The pull request changes only files in `OWL/Queries/`. Say what the texts say, never whether a law is good or how it is applied.

## Done when

The draft pull request adds the theorem in `OWL/Queries/`, names the finding issue, and the lint, the build, the axiom audit and `owl check --kind finding` pass. A maintainer reviews it.
