/-!
# Citations

A `Cite` names one snapshot in the text mirror, one version of one provision in one language, and
gives the exact words of it that a rule relies on. Every branch of a rule, every determined answer
and every human blocker carries citations, so every answer traces back to the text.

What a later lint relies on: every citation in a cell is a literal structure instance whose five
fields are string literals, either inline or as a definition of its own,
`def s3 : Cite := { source := "ZZ", provision := "wage-act/3", ... }`. Nothing about a citation is
computed. The quote check can then read each one from the file, find the snapshot
`<folder>/<provision>@<version>.<language>.md` in the pinned mirror, where `<folder>` is `source`
with `--` in place of its slash, and look for `quote` in its text.
-/

namespace OWL

/-- A citation: one version of one provision in one language, and the exact words relied on. -/
structure Cite where
  /-- The jurisdiction whose mirror folder holds the snapshot, such as `"ZZ"` or `"ZZ/harbour"`.
  The export writes this field as `jurisdiction`. -/
  source : String
  /-- The provision id: the publisher's citation form as a slug, such as `"wage-act/3"`. -/
  provision : String
  /-- The snapshot's version, the day this wording came into force, as `"YYYY-MM-DD"`. -/
  version : String
  /-- The snapshot's language, as a BCP 47 tag such as `"en"`. -/
  language : String
  /-- The words relied on, exactly as they are in the snapshot. -/
  quote : String
  deriving DecidableEq, Repr

end OWL
