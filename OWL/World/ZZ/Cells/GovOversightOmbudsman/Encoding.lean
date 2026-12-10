import OWL.World.ZZ.Cells.GovOversightOmbudsman.Local

/-!
# Zedland's ombudsman: the encoding

No law of Zedland sets up an ombudsman or an office like one for the national administration, so
the answer is "no rule", resting on the searches made. No text says so in as many words, so the
answer cites no evidence. Harbour City has an ombudsman of its own, in its own cell. The law is
invented.
-/

namespace OWL.World.ZZ.Cells.GovOversightOmbudsman

open OWL OWL.Topics.Gov.Oversight.Ombudsman.V1

/-- Where Zedland's law was searched for an ombudsman, and for what. Declared with `abbrev`, so
that the proofs that a branch and an answer rest on something see through the name to the list. -/
abbrev searches : List String :=
  [ "laws.zz.example, the constitution: ombudsman, complaints, administration",
    "laws.zz.example, every act in force: ombudsman, public defender, commissioner, complaints" ]

/-- No law sets up the office. The branch cites no text, since none speaks; it rests on the
searches. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "no-ombudsman"
        summary := "The national administration."
        basis := []
        searched := searches
        outcome := fun _ _ => .noRule searches [] } }

/-- Zedland's ombudsman cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovOversightOmbudsman
