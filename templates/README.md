# Templates

The files that a new cell and a new source guide start from: `owl new-cell` and `owl new-guide` fill them in, with the code in [tools/owllib/scaffold.py](../tools/owllib/scaffold.py). Each is named after the file it makes, with `.tmpl` added, so that no check reads a template as a file of the kind it makes.

| Folder | Makes |
| --- | --- |
| `cell/` | A cell's five files: `cell.toml`, `Local.lean`, `Encoding.lean`, `Cases.lean` and `NOTES.md` |
| `source-guide/` | A jurisdiction's `SOURCES.md` |

Each `{{name}}` is a placeholder for what the cell id, the registry, the topic's module or the first day of the cell say, such as `{{namespace}}` or `{{covers_from}}`. A line whose placeholders are all empty is left out, with the blank line it would leave: the sentence that says the law is invented is written for Zedland and Harbour City only.

A cell made from the template passes the lint and the style kit except where the law goes. `Encoding.lean` names `writeTheCitation` and `writeTheOutcome`, which nothing declares, so the lint reports both until the law is written in their place. `Cases.lean` holds no case, so the cases check fails until the cell has enough. In a source guide made from the template, each line that starts with "Write" says what to write in its place.
