/-!
# Names and ids

The spelling rules for the names a cell and a topic choose, checked inside Lean so that a badly
named branch or topic does not type-check. Each check works on the characters of a string, which
`decide` can evaluate for a literal.

- A kebab-case name, such as `statutory-rate`: lowercase letters and digits in words joined by
  single hyphens, starting with a letter. Branch names are kebab-case, and so is every value the
  export writes for a constructor.
- A topic id, such as `labor.minimum-wage`: two or three dot-separated segments, each starting
  with a lowercase letter and holding lowercase letters, digits and hyphens.

What a later lint relies on: nothing; these are the same rules the contracts state as patterns.
-/

namespace OWL

namespace Ident

/-- Whether a character is a lowercase ASCII letter or a digit. -/
def lowerAlnum (c : Char) : Bool :=
  ('a' ≤ c && c ≤ 'z') || ('0' ≤ c && c ≤ '9')

/-- Whether characters after the first letter of a kebab-case name are well formed: no hyphen
first, last or next to another. -/
def kebabTail : List Char → Bool
  | [] => true
  | ['-'] => false
  | '-' :: '-' :: _ => false
  | c :: rest => (lowerAlnum c || c == '-') && kebabTail rest

/-- Whether characters spell a kebab-case name, such as `statutory-rate`. -/
def kebab : List Char → Bool
  | [] => false
  | c :: rest => 'a' ≤ c && c ≤ 'z' && kebabTail rest

/-- The pieces of a list of characters between dots. -/
def segments : List Char → List (List Char)
  | [] => [[]]
  | c :: rest =>
    match segments rest with
    | [] => [[c]]
    | first :: others => if c == '.' then [] :: first :: others else (c :: first) :: others

/-- Whether characters are one segment of a topic id: a lowercase letter, then lowercase letters,
digits and hyphens. -/
def topicSegment : List Char → Bool
  | [] => false
  | c :: rest => 'a' ≤ c && c ≤ 'z' && rest.all (fun x => lowerAlnum x || x == '-')

/-- Whether a string is a topic id, such as `labor.minimum-wage`. -/
def topicId (s : String) : Bool :=
  let parts := segments s.toList
  (parts.length == 2 || parts.length == 3) && parts.all topicSegment

end Ident

end OWL
