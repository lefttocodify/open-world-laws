# CI

CI runs in three stages. The check stage runs a pull request's own code and tells its author what fails, fast; nothing it says is trusted. The verdict, the trusted stage, repeats the checks with the code on `main` and decides whether the pull request passes and who merges it. The publish stage runs after each merge and builds the data files the site reads.

| Stage | Workflow | Runs | Code it runs | Holds |
| --- | --- | --- | --- | --- |
| Check | `ci.yml`, `image.yml` | On every pull request and push | The pull request's | A read-only token, no secrets |
| Verdict | `verdict.yml` | On every pull request against `main` | `main`'s | A token that can set commit statuses and labels; the GitHub App's secrets in one job, once switched on |
| Publish | `publish.yml` | After each merge | `main`'s | A read-only token; the storage secrets in one job, once switched on |

Every decision a workflow makes is made by Python in `tools/`, which has tests. Each workflow step runs one command.

## The check stage

`ci.yml` runs these jobs, each with a read-only token and no secrets:

- `lint`: every linter, as `uvx --python 3.12 pre-commit run --all-files` does.
- `test`: the unit tests of `tools/`. Every git command the tools and their tests run names the folder it works in and inherits no `GIT_` variable (`owllib.gitdata.clean_environment`): a git hook, or a command that `git rebase --exec` runs, inherits `GIT_DIR` and others that name the repository being worked on, and a `git init` or `git config` run under them in a scratch folder writes to that repository instead. `tools/ci/tests/test_isolation.py` points those variables at a sentinel repository, runs the git helpers of `checks.py`, of `owllib` and of both test suites, and fails if any file of the sentinel's git folder changed.
- `build`: the lint, `lake exe owl-audit lint`, then the build, `lake build --wfail`, which can write only `.lake` (`jobs.py build`), then the re-check of what the build wrote: Lean's kernel replays every compiled module and the axiom audit walks every declaration, from a read-only folder (`jobs.py recheck`). Each runs in the build image with no network. It keeps the lint's report for the `check` job. The lint reads every Lean file as text before the build; [`docs/lint.md`](lint.md) explains it.
- `commits`: the commit-message lint, then the same checks on each commit of the pull request on its own (`tools/ci/checks.py replay`).
- `check`: `owl check` for the kind of pull request that the description's first heading declares, with `tools/ci/checks.py pull`, and the lint's report from the `build` job. It waits for that job, and when there is no report, the checks that read it fail.

`image.yml` builds the build image and the package in it. Only a push to `main` publishes the image, with a label that says which `Dockerfile` and `lean-toolchain` it was built from. The other jobs that build Lean pull it when that label matches their own files, and build the image otherwise ([The build image](#the-build-image)).

A pull request can change all of this: these jobs run from its own copy of the workflows and the tools. That is why they hold nothing worth taking, and why their results are advice for the author, not the verdict.

## The verdict

`verdict.yml` is the one workflow that runs in the base repository's context. It runs on `pull_request_target`, for pull requests against `main`, so GitHub runs the copy of the workflow on `main` whatever the pull request changes. Every job checks out `main` and runs `main`'s code. The pull request's commits are fetched by their commit id as git objects, never checked out, and read with git's plumbing commands (`owllib.gitdata`), so no hook, filter or diff driver a commit could bring runs.

GitHub refuses `pull_request_target` in a public repository unless an Actions policy allows it, so the verdict starts only while the policy in step 1 of [What to switch on](#what-to-switch-on) is in place.

It has four jobs.

- `pending` sets the commit status `verdict` on the pull request's head to pending as the run starts (`jobs.py pending`). A run starts on every push and on every edit of the description, which can change the kind the pull request declares. Without this step, an earlier run's success would stand while the new run works, and an automatic merge could rest on it. A short gap remains between the event and this job. Its token can set commit statuses, and nothing else.
- `lean` makes the build image from `main`'s `Dockerfile` (`jobs.py image`) and builds `main`'s audit program, with Core and the topics, before it fetches anything of the pull request. It then writes `main`'s files to a new folder outside the checkout, with the pull request's changes under `OWL/` on top (`jobs.py stage`). `main`'s `lakefile.toml`, `lean-toolchain` and `OWL/Audit/` stay `main`'s, whatever the pull request holds. It runs `main`'s lint over the folder, with both folders read-only (`jobs.py lint`), and keeps the lint's report. Only then does it build the folder with `lake build --wfail`, which can write nothing but the folder's `.lake` (`jobs.py build`), and re-check what the build wrote with programs the build could not reach (`jobs.py recheck`, [below](#the-re-check-of-the-compiled-files)). Every step runs in the build image with no network, and the job stops at the first that fails, so a file the lint rejected is never built. It holds no secret and its token has no permission.
- `verdict` repeats every check of `owl check` on the commits, with `main`'s code and `main`'s schemas and pin, and with the lint's report from the `lean` job, which it validates against `main`'s schema before reading it (`jobs.py verdict`). It never runs Lean: without a report, every check that reads one fails. It takes the `lean` job's result as one word. It gives the pull request the label of the kind it declares, such as `kind: cell`, and takes off any other kind's label: the claim job counts an account's merged cells and cross-reads by these labels. Last, it sets the commit status `verdict` on the pull request's head commit. Its token can set commit statuses and labels, and nothing else. It leaves a closed pull request alone, so that editing a description after the merge changes neither the label nor the status.
- `merge` turns automatic merge on or off, as the verdict decided (`jobs.py merge`). It runs only once the repository variable `OWL_AUTOMERGE` is `on`, in the protected environment `trusted`, with a token of the project's GitHub App.

### What a pull request cannot do

- **Run code where a secret or a write token is.** The `verdict` and `merge` jobs run `main`'s Python and nothing else. They read the pull request as git objects and as fields of the event, which they check one by one: the head must be a full commit id, the base `main`, the number a positive integer, the draft flag true or false, and the state open or closed. The pull request's Lean is compiled only in the `lean` job, which holds no secret and no token that can write, inside a container with no network.
- **Forge the result.** The status, the labels, the step outputs and every command the jobs run are built from fixed words and the names of checks. A kind is declared only by a first line that is exactly one of the templates' headings. A description that declares none makes the pull request maintenance, which a person merges. Text that a check reports from the pull request reaches only the run's summary, escaped.
- **Change what the verdict runs.** GitHub takes the workflow from `main`. The checks take their rules from the checkout of `main`: a pull request that edits a schema, a check, a number table or the pin is checked by `main`'s.

zizmor, which checks every workflow, reports any use of `pull_request_target`. That one finding is ignored on the trigger's line, with the reason.

The tests in `tools/owllib/tests/test_owl_verdict.py` and `tools/ci/tests/test_jobs.py` try each of these. They send pull requests that change the checks, loosen a schema, bring a symbolic link or a hidden file, or put headings, output lines and commands in their description. They also try an account name that is a search query, a head that was not fetched, an edit to a closed pull request, and a cell that also changes the build tooling.

### Why the Lean job's result is evidence, not proof

Compiling a Lean file runs code that the file brings: macros, elaborators and commands such as `#eval` run during the build. The `lean` job keeps that code from reaching anything of value: it holds no secret, its token has no permission, the container has no network, and the files it builds are a copy outside the checkout. Nothing it writes outlives the job except its result.

That code can still write what the build writes, the compiled files, and Lean does not check a compiled file when it loads one. It cannot reach the programs that judge them. The build sees the staged folder read-only but for its `.lake`, so the sources, the lakefile and the audit's sources stay as they were staged. The audit program that reads the compiled files is `main`'s, built before anything of the pull request was fetched, in a checkout the build never sees, and Lean's re-checker comes with the image. [The re-check](#the-re-check-of-the-compiled-files) reads the compiled files as data, and says what that establishes and what it does not.

The lint now runs first. It reads every Lean file of the pull request as text, with the syntax of `main`'s build, before anything of the pull request is compiled, and keeps each file to a syntax that runs no code while it builds: no command, attribute or modifier that adds syntax or runs code, and in a cell only the terms, names and proofs of its tables. A file it rejects is never built. So the build runs no code of the pull request's unless the lint's tables have a hole, which the re-check then bounds; [`docs/lint.md`](lint.md) lists what is still open. The lint's report is kept before the build starts, from a folder the build never sees, so the build cannot change what the verdict reads.

Every check that reads the report is built, so a cell that passes them all can merge on its own once `OWL_AUTOMERGE` is on. A flag from any of them keeps it for a person.

### The re-check of the compiled files

After the build, `jobs.py recheck` reads what the build wrote, in the build image with no network, with the staged folder and `main`'s checkout read-only. It first holds the build's library folder, `.lake/build/lib/lean`, to the package's own compiled files (`owllib.compiled`): the folder and each folder on the way to it must be folders, not links; at its top it may hold only `OWL`; and below, everything must be a plain file or a folder. Anything else at the top, such as a folder `Init` or a compiled file, would be a module that none of the steps below checks. Then:

1. **Core and the topics are `main`'s.** When the pull request leaves Core and the topics as they are, their compiled files must be byte for byte those of `main`'s build, which the job compiled from the same sources, with the same toolchain, before it fetched the pull request. Every file Lean can load for those modules is compared: the `.olean`, its parts and any `.ir`. A file missing, added or different fails, and anything in a file's place that is not a plain file fails unread (`owllib.compiled`). Lake's own records beside them (`.trace`, `.hash`, `.ilean`) are not compared: Lean never reads them when it loads a module. Lean 4.36 writes the same compiled files for the same sources, in any folder. When the pull request changes Core or a topic, they are its own build, and the next two steps check them like the rest.
2. **Lean's kernel replays every declaration.** `main`'s `owl-audit kernel` replays every declaration of every compiled module under `OWL/` but the audit's through Lean's kernel, each module against the modules it imports, as Lean's documentation on validating proofs describes: it loads and replays each module as `leanchecker`, the re-checker in Lean 4.36.0's toolchain, does. A module's imports are not replayed with it, so each must be one of Lean's own modules, whose package is in the toolchain's folder, or a module the replay checks too: a module that imports one of the audit's, which the replay leaves out and the pull request's build compiled, or any other compiled file, fails, and the replay reads neither. The replay and the axiom audit look modules up in the toolchain's folder first, then in the build's, and in no folder that `LEAN_PATH` names, so nothing the build wrote stands in for one of Lean's own modules. The modules are the compiled files under `.lake/build/lib/lean/OWL/`, so a new cell or topic needs no list, and a compiled module with no source is replayed too; a source with no compiled file fails. The replay runs in four processes at once, each replaying its share of the modules one after another; [Why not `leanchecker` itself](#why-not-leanchecker-itself) says why.
3. **The axiom audit.** `main`'s `owl-audit axioms` walks every declaration of the package's modules, whatever its name, and fails on any axiom but `propext`, `Classical.choice` and `Quot.sound`. It computes the axioms from the declarations, never from the lists Lean 4.36 stores in a compiled file, so a compiled file that lies about its axioms is caught.

The check stage's `build` job runs steps 2 and 3 with the pull request's own audit, and replay runs them on each commit, as `lake exe owl-audit kernel` and `lake exe owl-audit axioms`, after the same check of the library folder. When a step fails, `jobs.py` says how its program ended: the exit status; the signal that killed it, if one did, which docker gives as status 128 plus the signal's number; and the last lines of its error output, or that it wrote none.

A build can write a theorem the kernel never checked: Lean's option `debug.skipKernelTC` adds a declaration without it. A module that used it to add `1 = 2`, proved by `Eq.refl 1`, built, and the axiom audit found no axiom in it; `leanchecker` rejected it with a type mismatch. A module that added `False`, proved by `True.intro`, the same way, built; `owl-audit kernel` and `leanchecker` both rejected it, with the same message.

#### What a replayed module may import

Lean's kernel replays a module against its imports as they are, so an import that no step checks would have its declarations accepted as if checked, and the axiom audit would see a theorem where that import held an axiom. Until December 2026 two kinds of import were neither replayed nor Lean's own: the audit's own modules, and any compiled file a build wrote in the library folder outside `OWL/`. And the replay and the axiom audit looked modules up in the build's folder before the toolchain's, so a folder `Init` written there would have stood in for Lean's own: with files named `Init.olean` and `Init/Prelude.olean` in the build's folder, `main`'s replay read them for every module. Each needs a build that ran code, as do the cases under [What the re-check establishes](#what-the-re-check-establishes) that stay open.

`tools/owllib/tests/test_owl_compiled.py` and `OWL/Audit/Kernel/Tests.lean` test each rule with a crafted folder. With real compiled files, a cell that imported a module compiled outside `OWL/`, and one that imported the audit's `OWL.Audit.Modules`, were both refused, with the import named; with the fake `Init` files in the build's folder, the replay and the axiom audit passed, never having read them, and the check of the library folder named `Init`.

#### Why not `leanchecker` itself

Step 2 ran `leanchecker` until December 2026, when it began to fail the check now and then with no output at all: on `main` at 2bc08b9, on the first run of #34, on #35, and in both Lean jobs of #36, which changed one sentence of a document. On a scratch branch, eight runners each built `main` and ran `leanchecker` eight times as the re-check did. On one, three of the eight runs ended with exit status 139, a segmentation fault, after 31 to 34 s; the runner's system log gave the same faulting address each time, read in `lean_name_eq` in Lean's runtime library. The other 61 runs passed, in 27 to 39 s. Memory was not the cause: `leanchecker` used at most 2.1 GiB, on runners with 15.3 or 15.6 GiB, and docker reported no process killed for memory.

`leanchecker` in Lean 4.36 replays every module in a task of its own, all at once in one process, on as many threads as the machine has processors; passing it four roots does not make four checks. Each task reads its module's imports into memory and frees that memory when it ends (`Environment.freeRegions`). Lean's `findOLean`, which every import calls, keeps the name of each package it has found, such as `Init`, in a cache that all the tasks share. Tasks that look modules up at once can overwrite each other's entries, which Lean's comment on the cache allows for, and the name a task then stores can be one it read from an import's compiled file, in memory the task later frees. The faulting address lies in `Init.olean` as Lean maps it, at the hash of the name `Init`. A later lookup compares names, and reads that address while no task has the file mapped there.

`owl-audit kernel` shares the modules among four processes, and each process replays its modules one after another, so no process frees one module's imports while it reads another's. Before it reads a module, each process looks up every package on the search path by a name it made itself, so the cache never holds a name from a compiled file. A process that dies anyway fails the step, which says how it ended; nothing is retried, since a rerun would hide a crash that could recur.

Four of those runners also ran `owl-audit kernel` after each run of `leanchecker`. It took 24 to 34 s, against 28 to 39 s for `leanchecker`, and was faster in every round, by 15 to 19% on average on each runner; it used at most 766 MiB, against 2.1 GiB. Over every scratch run it passed 64 times in 64: in four processes it took 18 to 34 s and at most 830 MiB, and in one, 62 to 66 s.

#### What the re-check establishes

When the re-check passes, this is established:

- the build's library folder holds only the package's compiled files, as plain files and folders;
- every declaration in the package's compiled files, Core, the topics and the cells, is accepted by Lean's kernel against the modules it imports, each of them one of Lean's own, read from the toolchain's folder, or one the replay checks too, and rests on no axiom beyond the three;
- when the pull request does not change Core or the topics, its cells were checked against `main`'s compiled Core and topics, not against files its build wrote;
- the programs that decided it were built from `main` alone, or come with the image, and the build could write neither them nor the folders they ran from.

It does not establish:

- **That the compiled files say what the sources say.** A build that ran code could write other declarations than its sources: a case stated otherwise, or left out. The kernel accepts any well-typed declaration and knows nothing of the sources. Only the lint keeps a build from running code. `lake comparator`, in the same toolchain, compares named theorems with the statements of a reference, which a cell's own cases do not have.
- **That reading a crafted compiled file is safe.** Lean loads a compiled file by mapping it into memory as it is written. Lean's documentation says the re-checker "trusts that the `.olean` files are structurally correct" and is "prone to an attacker crafting invalid `.olean` files (e.g. invalid pointers, invalid data in strings)"; the axiom audit loads them the same way. A build that ran code could write such a file to take over the re-checker or the audit as they read it: in a container with no network, no credential and only read-only folders, where it could change the job's result and nothing else. This stays open. `lake check`, in the same toolchain, replays an export of the declarations in a text format instead, but the export is written by a program that loads the compiled files, so a crafted file would attack that program instead.
- **That Lean's kernel is right.** The toolchain ships independent checkers of that export format, among them `nanoda_bin`, which `lake check --paranoid` runs. They are not run here. On a laptop, exporting a `main` of 105 modules and replaying the export took 51 s and 81 s, where `leanchecker` over the compiled files of 164 modules took about 10 s.

### What loading a compiled file runs

Besides reading memory, loading a compiled file can run code in two ways, and Lean 4.36 runs neither unless the loading program asks:

- **Initialisers.** A module's `initialize` and `[init]` declarations run when a program imports it with initialisers switched on (`enableInitializersExecution`) and its extensions loaded. `lean` does both when it compiles a module: a probe module whose `initialize` wrote a file wrote it when another module that imports it was built, though not when it was built itself.
- **Extensions.** Importing with extensions loaded (`loadExts := true`) runs each environment extension's import step over the entries the compiled files store, and some steps evaluate the declaration an entry names with Lean's interpreter: a parser, a macro or an elaborator that a module declared.

The kernel replay and the axiom audit import with no extension loaded and never switch initialisers on, so neither runs either way: `leanchecker`, whose loading the replay repeats, read the probe module and wrote nothing, nor did a program that imports it as the audit does. The lint loads Core and the topics with both, since parsing with their syntax needs them. The library rules keep every initialiser, parser, macro and elaborator out of Core and the topics, and a build compiles only files the lint accepted. What is left open is the lint's second reading of a pull request that changes Core or a topic; [`docs/lint.md`](lint.md#open) says why it is bounded.

### The build image

Each job that builds Lean makes the build image with `jobs.py image`. It pulls `ghcr.io/lefttocodify/open-world-laws-build:main` with no credential and reads the label `owl.build-inputs`, which the image workflow writes on the image it publishes: the SHA-256 of the `Dockerfile` and `lean-toolchain` it was built from (`jobs.py image-label`). When the label is the digest of the job's own two files, the job uses that image. When the pull fails or the label differs, it builds the image from its own `Dockerfile`, as every job did before. Only a push to `main` publishes the image, so a pull request can change neither the image nor its label, and the verdict compares the label with `main`'s files. No job that builds Lean holds a credential for the registry or the `packages` permission.

The package is private, so today the pull fails and every job builds the image; making it public is step 7 of [What to switch on](#what-to-switch-on). The time a job takes with the pulled image is not measured until then.

The verdict's `lean` job took 96, 113 and 119 s in three runs before this change: building the image took 45 to 59 s of it, `main`'s audit program 13 to 23 s, the lint 7 to 12 s, the build 12 to 23 s and the axiom audit 3 to 5 s. The check stage's `build` job runs the same steps with the pull request's own audit. On the pull request that added the re-check, over a `main` of 195 modules and 41 cells, it took 51 s to build the image, 19 s for the lint with its audit program, 19 s for the build and 23 s for the re-check, nearly all of it `leanchecker`; the axiom audit took 1 s. The re-check therefore adds about 20 s to the `lean` job, where the axiom audit alone took 3 to 5 s.

### A pull request that changes the build tooling

The `lean` job always takes the build tooling from `main`: `lakefile.toml`, `lakefile.lean`, `lake-manifest.json`, `lean-toolchain` and everything under `OWL/Audit/` (`is_tooling` in `owllib.verdict`). So it builds a pull request that changes the tooling on a mix of `main`'s tooling and the pull request's other Lean files, and that mix need not build. A change to Core's names together with the audit or the export that reads them is one example. The verdict therefore does not judge the `lean` job's result on such a pull request:

- the pull request passes or fails on the other checks alone;
- the summary reports the `lean` job's result as not judged, and lists the tooling the pull request changes;
- "it changes the build tooling" is among the reasons a person merges it, and it never merges on its own, whatever kind it declares.

The untrusted `build` job of the check stage builds the pull request's own tooling, and stays required. A pull request of a kind that merges on its own (a cell, a review, a refresh or an amendment) is kept to one cell's folder by the scope check, so a change to the tooling fails that check.

### Why a commit status

A `pull_request_target` workflow reports its jobs on `main`'s commit, not on the pull request's, so branch protection cannot require them. The `verdict` job therefore sets a commit status named `verdict` on the pull request's head itself. Branch protection should require it from GitHub Actions only, so that no other app can set it. A fork's own workflows get a read-only token and cannot set statuses.

### Who merges

The verdict passes a pull request when no check failed and the `lean` job succeeded, or, when the pull request changes the build tooling, when no check failed. The pull request merges with no person only when, in addition:

- its description declares a kind that merges automatically: a cell, a review, a refresh or an amendment;
- it does not change the build tooling;
- every check is built: a check that is not built yet keeps every pull request out of automatic merge;
- no check flags anything for a person: a check flags what may be right but needs a reader, such as a figure that no quote is seen to state, and a flag never fails a pull request;
- it is not a draft;
- its author has had at least 2 pull requests merged before.

Otherwise a person merges it, and the status says why. The `merge` job then runs `gh pr merge --auto --rebase --match-head-commit` with the head commit the verdict judged, so a later push cannot ride on an earlier verdict, and turns automatic merge off when the verdict says no. It merges with the GitHub App's token, not the workflow's, so that the merge starts the publish stage: GitHub starts no workflow for a push made with a workflow's own token.

The merge queue is not used. A merge group runs `ci.yml` from the group's own commit, which holds the pull request's changes, so the queue would add nothing the verdict trusts. Branches need not be up to date before they merge either, which leaves the open point below.

The verdict does not yet check a steward's approval against a list of stewards, as `GOVERNANCE.md` describes: no list of stewards is on `main` yet.

### Open point: a verdict goes stale when `main` changes

A verdict judges a pull request against `main` as it was when the verdict ran: the checks and their rules, the pin, Core, the topics and the build tooling. Branches need not be up to date, so `main` can change after the verdict, and the pull request can still merge on it. A change to `main` outside cell folders can turn a pass into a failure. A change inside a cell folder matters only through a module outside them that imports two cells, such as a query in `OWL/Queries/`. Two pull requests that each change one of those cells can each pass alone, and the module can stop building once both merge.

This must be closed before `OWL_AUTOMERGE` is switched on. The likely answer is a trusted job that runs on each push to `main` that changes anything outside cell folders. It would turn off automatic merge on every open pull request and judge each one again. A module that imports two cells needs the same treatment when one of its cells changes. The job is not built.

## The checks that read the lint's report

The quote, number, conformance and cases checks take what a Lean file says from the lint's report, `lint-report/1`, and never parse Lean (`owllib.checks.cells`). They read each cell folder that a pull request touches, as long as it still holds a file, and each `Interactions.lean` it adds or changes; `owl check --all` reads every one. A cell or a file the report leaves out fails the check, and so does a missing report. Each check decides as follows.

- **Quote** (`owllib.checks.quote`). Every quote in a registry entry, a cell or an interaction record occurs in the snapshot it cites, in the pinned mirror. The two are compared in the mirror's matching form, which its `tools/text/README.md` defines and `cell/1` promises: both in NFC, each run of white space one space, nothing else folded. A quote's matching form has at least 20 characters, so a phrase such as "five years" cannot pass by chance in a text that says something else. A citation of a snapshot whose text was taken down fails, as `texts-pin/1` says, and so does one under a restricted licence, whose text the mirror never holds. The mirror's dates give two flags for a person, never a failure, on a citation that a version of a cell's rule or an interaction record rests on: the wording it names was not in force at any time while the version holds, or the publisher marked the provision repealed, annulled or spent on the day the text was retrieved, and the version still holds on that day or later. A publisher's status is what its page said that day, which can lag the law or run ahead of it, so it calls for a reader and settles nothing. Evidence that there is no rule is exempt from both, since it may cite a statement made at any time: the basis of a branch that rests on searches, of a "no rule" answer, of an answer that reports searches, and of a kind on a checklist found absent by searching.
- **Number** (`owllib.checks.number`). Every figure of a determined answer is looked for in the quotes that the answer and its branch rest on, in digits or in words, with the tables of `numbers/1`, as `tools/schemas/README.md` describes. The figures are the amounts the lint's report gives the answer. A rounding's step is not one: a rounding, such as the `{ step := 1, mode := .up }` of `wage.scale { num := 320, den := 1 } { step := 1, mode := .up }`, is the cell's own statement of how it computes, which no text states as a figure, while the multiplier, 320, is a figure. Nor is the zero a schedule's first band starts at, since Core requires the first band to start at zero and no text states it; a zero anywhere else is a figure. `OWL/Audit/Lint/Tests.lean` tests both. A figure that no quote is seen to state is flagged for a person, never failed, since a text can state a figure in a way no table reads; so is one that only another reading of ambiguous digits states, one whose quotes are in a language with no table, and a sum in a currency that `tools/currencies.toml` lacks. The check therefore fails only when it cannot read a cell. It reads the answers the cell gives: an answer that a case writes in `Cases.lean` for a cell the cell needs is what the case supposes that cell answers, and that cell states its own figures. A limit of one term is the figure 1, and a text often states it with no number at all, as "may not serve again" or "may not be elected again" does; such a limit is flagged, like any figure no table reads, and a person confirms it, since the check is never taught to read a figure into a phrase. "A single term" is read: the English table has "single" as 1, beside "once".
- **Conformance** (`owllib.checks.conformance`), its data part. The build checks that `cell` has the type `Cell` of its topic; this check reads what the type cannot say. The `cell` definition names the jurisdiction and topic that the cell's folder stands for, and gives the id, topic, topic version, first day and needs that `cell.toml` gives. The topic version is defined in the module its id and version name, and `main` defines it: the module is in the tree the pull request starts from. A maintenance pull request may add a topic version together with its first cells, as the first civic topics came, since a person reviews and merges it; any other kind that adds one fails here, as it fails the scope check. Each need names a cell id of a registered jurisdiction, and the needs of every `cell.toml` form no cycle, which Core leaves to CI.
- **Cases** (`owllib.checks.cases`). A cell has at least 5 cases of its author's, enough for the standard question, each exception and each boundary. Every branch or exception that gives a determined answer is exercised by a case, its author's or a reviewer's: one that evaluates the cell on a date of the branch's version and names the branch, as `(cell.fire date facts).1 = "apprentice"` does, or pins an amount the branch gives, or is of a version that has that branch alone. That each case holds is the build's job. Both halves read the report, not the compiled cell. The count needs nothing more. Which branch a case fires could be read exactly only by reducing the compiled cell at the case's date and facts, and the compiled cell is the contributor's data, made in the job that builds contributed code, whose outputs the verdict does not read. So a case counts for a branch it names, or whose amount it pins, whatever its statement says of it; a person reading the cases judges what each tests.

The mutation check is not built. It would run on review pull requests, in a job like `lean`, with `main`'s programs: for each cell, 5 to 8 copies of its `Encoding.lean`, each with one change at a place the report gives, such as an amount one unit up or down or the first day of a version one day later. The lint would also report where each exception's condition is written, so that a copy can negate it. Each copy is linted and built with its cases in a container with no network, and a copy whose cases all still pass is a change the cases do not pin, which is flagged for the reviewer. A copy is changed at the report's places, not by reading Lean again.

## The publish stage

`publish.yml` runs after each merge, with `main`'s code.

- `data` runs the export, `lake exe owl-export`, in the build image with no network, and checks every file it wrote against its contract: `board/1`, `cell/1` or `matrix/1` (`jobs.py data`). A file must be at the path its contract fixes, valid against its schema, and not a made-up file. It holds a read-only token and no secret. Until `main`'s lakefile declares `owl-export`, it says the export is not built yet and builds nothing.
- `upload` checks the files again, since it runs no Lean and trusts nothing it did not check, then uploads them to Cloudflare R2 (`jobs.py upload`). It runs in the environment `trusted`, only when there are files and the repository variable `OWL_DATA_BUCKET` names the bucket. It uploads nothing until the storage secrets exist, and says so.

## The ledger

The ledger holds what no contributor may write: each merged cell's level, revisions, the mirror commit it was checked against and when, and the credit for the work. It lives on its own branch, `ledger`, in the format of contract `ledger/1` (`tools/schemas/README.md`). The trusted stage writes it after a merge with `owllib.ledger`, which has tests. That code commits on top of the branch and does nothing while the branch does not exist.

Nothing creates the branch yet, and no job calls the writer yet. That job needs the branch, the App to push to it, and the export to read it.

## What to switch on

Every workflow here is harmless until the owner switches it on, and correct once switched on. Automatic merge also waits for the open point in [Who merges](#who-merges). In order:

1. **An Actions policy that lets the verdict start.** In place since 10 December 2026. GitHub refuses `pull_request_target` in a public repository unless an Actions policy allows it: the run ends in a startup failure, with no job run and no status set. The policy "Verdict on pull_request_target" targets `.github/workflows/verdict.yml` alone, the one workflow that uses the event, and allows that event. To check it, list the repository's policies: `gh api repos/{owner}/{repo}/actions/policies`. To remove it, delete it by its id: `gh api -X DELETE repos/{owner}/{repo}/actions/policies/<id>`. The verdict then no longer starts, and while branch protection requires `verdict`, no pull request can merge.
2. **The GitHub App.** Create it with these repository permissions: Contents, read and write; Pull requests, read and write. Install it on this repository only: an App's private key can act on every repository the App is installed on, so the text mirror has an App of its own, whose secrets take the same names there. It merges pull requests, so that a merge starts the publish stage, and will push to the ledger.
3. **The environment `trusted`.** Create it with deployment branches limited to `main`. Its secrets: `APP_CLIENT_ID` and `APP_PRIVATE_KEY`, the App's client id and private key; `CLOUDFLARE_ACCOUNT_ID`, `R2_ACCESS_KEY_ID` and `R2_SECRET_ACCESS_KEY`, for the upload. `CLOUDFLARE_API_TOKEN` belongs there too, for the site's deploy; no job in this repository reads it.
4. **Branch protection on `main`.** Require the checks `lint`, `test`, `build`, `commits`, `check` and `image`, and the status `verdict` from GitHub Actions only. Require a linear history. Require no approval: the project has one maintainer, who cannot approve their own pull requests. A change outside cell folders never merges on its own anyway, since the verdict leaves it to a person. Do not require branches to be up to date: with many cell pull requests open, each merge would restart every other pull request's checks. That leaves a verdict free to go stale, the open point in [Who merges](#who-merges). Allow auto-merge in the repository's settings.
5. **Repository variables.** `OWL_AUTOMERGE` = `on` lets pull requests that pass the verdict merge on their own. Do not switch it on before the open point on stale verdicts is closed. Any other value pauses automatic merge: the `merge` job no longer runs, so no further pull request is set to merge on its own. A pull request already set to merge keeps that setting until a maintainer turns it off with `gh pr merge <number> --disable-auto`. `OWL_DATA_BUCKET` = the R2 bucket's name starts the upload. `OWL_CLAIMS` = `on` opens claims (see `CONTRIBUTING.md`); `OWL_CLAIM_BOTS` names other accounts whose grant comments the claim job trusts, and is not needed while the job posts with the workflow's token.
6. **The ledger branch.** Create `ledger` as a branch with no history, and protect it so that only the App can push. Then the job that writes it can be added to `publish.yml`.
7. **The build image, public.** In the settings of the package `open-world-laws-build`, make it public. The jobs then pull the image `main` published instead of building it ([The build image](#the-build-image)). A job that cannot pull it, or finds it built from other files, builds it as before.

The `merge` and `upload` jobs run only once their variables are set in step 5, so no run of theirs creates the environment before step 3 sets it up.

## Run the stages yourself

- `tools/owl check` runs the checks of the check stage's `check` job on your branch.
- `uv run --python 3.12 --no-project python tools/ci/checks.py replay --range main..HEAD` checks each commit on its own, as the `commits` job does.
- The verdict's jobs read the event file that GitHub writes. Their tests show each of them with a made-up event, a made-up GitHub and a small repository.
