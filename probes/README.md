# Probes

A probe is a change to a live cell, built to be stopped, with the check that must stop it and what that check must say. `tools/ci/probes.py run` makes each probe's change in a scratch copy of the checkout and runs the checks in the order the pipeline runs them. The first check that does not pass must be the one the probe names, with the status it names, and one of the lines that check prints must hold the probe's message. A probe that names `none` must pass every check.

The probes are evidence for the checks, not part of them: a pull request is judged by the checks alone. When a check changes what it says, the probes that name it change with it, in the same pull request.

## Running them

```sh
python3 tools/ci/probes.py list
python3 tools/ci/probes.py run                    # every probe, Lean on this machine
python3 tools/ci/probes.py run control/comment data/no-signoff
python3 tools/ci/probes.py run --image owl-build  # Lean in the build image, with no network
```

The runner reads the pinned text mirror from owl's cache, fetching it first if it must, or from a folder given with `--mirror`. The workflow `probes.yml` runs every probe with `--image`, so it also builds the probes that say what their change does with the lint switched off.

## A probe's file

Each probe is a TOML file under a folder of its group. Its path, without `.toml`, is its name, such as `lint/eval`.

| Key | Meaning |
| --- | --- |
| `about` | What the change does, in a sentence or two. |
| `check` | The first check that must not pass, or `none` for a change every check passes. |
| `status` | `failed`, the default, or `flagged` for a check that flags what a person must read. |
| `message` | Text that a line the check prints must hold. Not with `none`. |
| `cell` | The cell changed, from `OWL/World/`: `ZZ/Cells/LaborMinimumWage` by default. |
| `kind` | The kind the probe's pull request declares: `amendment` by default. |
| `signoff` | Whether the probe's commit is signed off: `true` by default. |
| `snapshots` | The snapshots of the text mirror that the hash check is to read. |
| `[[change]]` | A change to a file: `file`, a path in the cell's folder, or `path`, a path from the root; `at`; `text`; and `old` for a replacement. |
| `[[mirror]]` | A change to a file of the pinned text mirror: `path`, `at`, `text` and `old`. |
| `[unlinted]` | What the change does when it is built with the lint switched off. |

`at` says where a change goes:

- `end` puts the text before the cell's `end` of its namespace;
- `after` puts it at the end of the file;
- `start` puts it at the start;
- `replace` replaces `old`, which must be in the file exactly once;
- `file` writes the text as the whole file;
- `delete` deletes the file.

No probe changes Core or the topics: a person merges every change to them.

## The checks, in order

| Check | What runs |
| --- | --- |
| `scope`, `schema`, `signoff`, `hash` | owllib's checks, on the probe's commit |
| `lint` | the checkout's lint |
| `build` | the Lean build, with warnings as errors |
| `library` | the build's library folder holds only the package's compiled files |
| `compiled` | the compiled Core and topics are those of the checkout's build |
| `kernel` | the checkout's audit program replays every compiled module through Lean's kernel |
| `axioms` | the checkout's audit program reads every declaration for axioms |
| `code` | the checkout's audit program reads what every declaration is compiled from |
| `quote`, `number`, `conformance`, `cases`, `classes` | owllib's checks, with the lint's report |

The checkout is built once, and its build is the program the lint, the kernel replay and the two audits run. The lint reads every probe in one run, each in a copy of its cell under a folder name of its own, but a probe that changes a file outside its cell is linted alone. Each probe that the lint lets through is built in a folder of its own, from the checkout's build. The checkout's audit program is built before its files, because each of those two builds compiles the program's root module again after the other, and the runner stops unless Lake then finds nothing left to build. A probe's build thus compiles only what its change touches, and a cell that writes over a compiled file while it builds is never compiled beside a module that reads that file.

## With the lint switched off

A probe whose change the lint stops can also say, under `[unlinted]`, what its change does when it is built anyway, as a contribution that found a way past the lint would be. That build runs the probe's code, so it runs only in the build image, with `--image`; without it, the runner skips it and says so.

| Key | Meaning |
| --- | --- |
| `check` | The first of the Lean checks, `build` to `code`, that must not pass, or `none`. |
| `status`, `message` | As for the probe. |
| `output` | Lines the build must print. |
| `absent` | Lines the build must not print. `{canary}` stands for a value the runner makes up and sets in its own environment before the build. |
| `host` | Paths in the checkout that must not exist after the build. |

## The groups

| Folder | What its probes do |
| --- | --- |
| `control/` | Changes every check passes: a comment, so that the runner's own setup is seen to stop nothing, and a comment in Arabic with the marks of direction that the lint allows. |
| `data/` | One or more probes for each of owllib's checks: a change outside the cell, two cells, a version of a topic that does not exist, a commit not signed off, a snapshot that no longer matches the manifest, a snapshot that the pinned mirror does not hold, a quote that the snapshot does not hold or that is too short, a figure that no quote states, a branch that no case exercises, an exception that no line of the notes' "Classes" names, and notes that say a class is not encoded. |
| `lint/` | One probe or more for each of the lint's rules, among them a case proved by `and_intros <;> rfl` and a negation proved by `decide`, which every check passes, an equality proved by `decide`, which the lint stops, and the snippets that try to run code, add syntax, leave a proof unchecked or reach a name the lint does not know. |
| `field/` | Field words: a word of Lean's library, a leading dot that names nothing, a name written in full, and `map`, a word that Core shares with Lean's library. |
| `target/` | The forms of a delegated answer's target: actors with no field and with a name, every tier below, and forms the lint does not read. |
| `lean/` | A change the lint lets through and Lean's build stops: a case whose statement is false, proved by `decide` and by `and_intros <;> rfl`, and one too deep for Lean's recursion limit, which stops with Lean's error and no crash. |
| `barrier/` | What stops a change after the lint, with the lint switched off. The kernel replay stops a theorem added without the kernel's check, and an import of the audit. The axiom audit stops an axiom, a private one, one outside the project's namespace, `native_decide`, and an axiom whose build replaced the audit program in its own folder. The library and compiled checks stop a file a build adds beside or among the compiled files, and a compiled file of Core it replaces. The compiled-code audit stops what gives a definition other compiled code than the definition the kernel checked: `implemented_by`, `extern`, `csimp`, a `partial def`, the `Repr` Lean derives with one for a type that holds itself inside another type, a `ctorIdx` written by hand, and an import of Lean. One, a definition named as the code Lean compiles another from, is not built with the lint off: Lean 4.36 panics thousands of times writing its module's C. |
| `runtime/` | What code that runs while a cell builds can reach in the build image: the runner's environment, the checkout's files, and the network, by name and by address. |
| `junk/` | Changes that are well formed but are not what they seem: a day the calendar does not have, a name with a letter from another script, a bidirectional control in a comment, a quote, a cell's notes, its `cell.toml` and a review's notes, which the lint refuses, an empty quote, and a cell that answers every question with a gap, which no check rejects. |

Two of owllib's checks have no probe. `conformance` holds a cell's `cell` to its `cell.toml` and to `main`'s topics, but the lint's `toml` rule and the schema check stop each such change first; it would see first only a topic that the pull request adds, and no probe changes a topic. `cells` reads the lint's report for every cell, and no change to a cell makes the lint leave one out.
