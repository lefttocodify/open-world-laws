import OWL.Audit.Lint.Basic

/-!
# Bidirectional controls

A bidirectional control changes the order in which a text is shown, and not the characters it
holds: a comment can show its words in another order than the one Lean reads, and a quote can look
like the text of a law while it holds other characters. The lint refuses the embeddings, overrides
and isolates, U+202A to U+202E and U+2066 to U+2069, anywhere in the files under `OWL/World/`: a
jurisdiction's, its cells' and their reviews', Lean, TOML and Markdown alike (rule `bidi`). The
marks U+200E and U+200F, and the joiners U+200C and U+200D, stay allowed: text in Arabic, Hebrew
and Persian needs them.

The rule reads a file's bytes, not its parsed text, so it reads a file that is not UTF-8 text too,
and a comment, a string and a Markdown file alike.
-/

namespace OWL.Audit.Lint

/-- The bidirectional controls the lint refuses: each code point, and the code point and name a
message gives it. -/
def bidiControls : List (Nat × String) :=
  [(0x202A, "U+202A LEFT-TO-RIGHT EMBEDDING"), (0x202B, "U+202B RIGHT-TO-LEFT EMBEDDING"),
   (0x202C, "U+202C POP DIRECTIONAL FORMATTING"), (0x202D, "U+202D LEFT-TO-RIGHT OVERRIDE"),
   (0x202E, "U+202E RIGHT-TO-LEFT OVERRIDE"), (0x2066, "U+2066 LEFT-TO-RIGHT ISOLATE"),
   (0x2067, "U+2067 RIGHT-TO-LEFT ISOLATE"), (0x2068, "U+2068 FIRST STRONG ISOLATE"),
   (0x2069, "U+2069 POP DIRECTIONAL ISOLATE")]

/-- The roles, as the report names them, of the files the rule reads: every file under
`OWL/World/`. -/
def bidiRoles : List String :=
  ["registry", "sources", "interactions", "cell-toml", "notes", "local", "encoding", "cases",
   "review-toml", "review-cases", "review-notes"]

/-- Whether a byte continues a character in UTF-8, rather than starting one. -/
def continues (b : UInt8) : Bool :=
  b &&& 0xC0 == 0x80

/-- Each bidirectional control in a file's bytes, as a problem at its line and column. Every
control the rule refuses is three bytes in UTF-8, the first 0xE2, and a column counts characters,
as Lean and an editor count them. -/
def bidiProblems (file : String) (bytes : ByteArray) : Array Problem := Id.run do
  let mut found := #[]
  let mut line := 1
  let mut column := 1
  for i in [0:bytes.size] do
    let b := bytes[i]!
    if b == 0x0A then
      line := line + 1
      column := 1
    else if !continues b then
      let second := bytes[i + 1]?.getD 0
      let third := bytes[i + 2]?.getD 0
      if b == 0xE2 && continues second && continues third then
        let code := 0x2000 + ((second.toNat &&& 0x3F) <<< 6) + (third.toNat &&& 0x3F)
        if let some name := bidiControls.lookup code then
          found := found.push {
            place := { file, line, column }, rule := "bidi"
            message := s!"{name} is not allowed: a bidirectional control shows the text around \
              it in another order than the one Lean and the checks read; the marks U+200E and \
              U+200F are allowed" }
      column := column + 1
  return found

end OWL.Audit.Lint
