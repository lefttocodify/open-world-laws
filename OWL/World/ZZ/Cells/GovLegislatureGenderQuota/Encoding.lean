import OWL.World.ZZ.Cells.GovLegislatureGenderQuota.Local

/-!
# Zedland's gender quota: the encoding

Article 24 of the constitution says that the Assembly should reflect a balanced representation of
women and men, and sets no quota. From 1 July 2022, section 6 of the Representation Act requires at
least two women and two men among every five consecutive candidates on a list, except on a list of
fewer than five candidates. No text reserves seats for women. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovLegislatureGenderQuota

open OWL OWL.Topics.Gov.Legislature.GenderQuota.V1

/-- Where Zedland's law was searched for a quota on lists and for seats reserved for women, and
for what. Declared with `abbrev`, so that the proofs that a branch and an answer rest on something
see through the name to the list. -/
abbrev searches : List String :=
  [ "laws.zz.example, the constitution: women, men, sex, gender, quota, reserved seats",
    "laws.zz.example, every act in force: women, men, sex, gender, quota, balanced, reserved \
      seats, lists" ]

/-- Constitution, article 24: an aim of balance, with no quota. -/
def a24 : Cite :=
  { source := "ZZ", provision := "constitution/24", version := "2001-01-01", language := "en"
    quote := "The Assembly should reflect a balanced representation of women and men." }

/-- Representation Act 2000, section 6, inserted from 1 July 2022: the quota. -/
def s6 : Cite :=
  { source := "ZZ", provision := "representation-act/6", version := "2022-07-01", language := "en"
    quote := "Among every five consecutive candidates on a list, at least two must be women and at \
      least two men." }

/-- Representation Act 2000, section 6: short lists. -/
def s6short : Cite :=
  { source := "ZZ", provision := "representation-act/6", version := "2022-07-01", language := "en"
    quote := "This section does not apply to a list of fewer than five candidates." }

/-- Before section 6, no text set a quota or reserved seats. Article 24 states an aim and sets no
quota, so the branch cites no text and rests on the searches; its answer keeps article 24 as
evidence. -/
def beforeQuota : Rule Local Answer :=
  { inForce :=
      { start := { year := 2001, month := 1, day := 1 }
        stop := some { year := 2022, month := 6, day := 30 } }
    general :=
      { name := "no-quota"
        summary := "Any list of candidates, before section 6."
        basis := []
        searched := searches
        outcome := fun _ _ => .noRule searches [a24] } }

/-- A list of fewer than five candidates: section 6 does not apply to it. -/
def shortList : Exception Local Answer :=
  { name := "short-list"
    summary := "A list of fewer than five candidates."
    basis := [s6short]
    searched := searches
    applies := fun _ l => l.short
    outcome := fun _ _ =>
      .determined
        { candidates := .determined [] [s6short]
          reserved := .noRule searches [] }
        [s6short] }

/-- From 1 July 2022: at least two women and two men among every five consecutive candidates. -/
def fromQuota : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 7, day := 1 } }
    general :=
      { name := "placement"
        summary := "A list of five candidates or more."
        basis := [s6]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { candidates := .determined [.placement 2 5 .everyRun .eachSex] [s6]
              reserved := .noRule searches [] }
            [s6] }
    exceptions := [shortList] }

/-- Zedland's gender-quota cell. The standard list is a full list for a constituency. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { short := false }
    versions := [beforeQuota, fromQuota] }

end OWL.World.ZZ.Cells.GovLegislatureGenderQuota
