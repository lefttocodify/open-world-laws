import OWL.World.ZZ.Cells.GovProsecutionChief.Local

/-!
# Zedland's chief prosecutor: the encoding

Article 60 of the constitution puts the Prosecutor General at the head of the public prosecution
service, appointed by the President on the Government's proposal after consulting the Judicial
Council. Article 61 gives the Prosecutor General the term of office of a judge of the Supreme
Court, ending also when the Government that proposed them leaves office. Article 62 lets the
President dismiss the Prosecutor General for serious misconduct, on the Government's proposal,
and article 63 lets the Minister of Justice give general instructions in writing, and no one
instructions in a particular case. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovProsecutionChief

open OWL OWL.Topics.Gov.Prosecution.Chief.V1

/-- The answer of Zedland's apex-court cell, taken as a fact. -/
abbrev apexCourt : Need :=
  { jurisdiction := "ZZ", topic := OWL.Topics.Gov.Judiciary.ApexCourt.V1.topic }

/-- Constitution, article 60: the office. -/
def a60 : Cite :=
  { source := "ZZ", provision := "constitution/60", version := "2001-01-01", language := "en"
    quote := "The Prosecutor General heads the public prosecution service." }

/-- Constitution, article 60: the appointment. -/
def a60appoint : Cite :=
  { source := "ZZ", provision := "constitution/60", version := "2001-01-01", language := "en"
    quote := "The President appoints the Prosecutor General on the proposal of the Government, \
      after consulting the Judicial Council." }

/-- Constitution, article 61: the term is a judge of the Supreme Court's. -/
def a61 : Cite :=
  { source := "ZZ", provision := "constitution/61", version := "2001-01-01", language := "en"
    quote := "The Prosecutor General's term of office is that of a judge of the Supreme Court." }

/-- Constitution, article 61: the term ends with the Government. -/
def a61government : Cite :=
  { source := "ZZ", provision := "constitution/61", version := "2001-01-01", language := "en"
    quote := "The Prosecutor General also leaves office when the Government that proposed them \
      leaves office." }

/-- Constitution, article 62: dismissal. -/
def a62 : Cite :=
  { source := "ZZ", provision := "constitution/62", version := "2001-01-01", language := "en"
    quote := "The President may dismiss the Prosecutor General for serious misconduct, on the \
      proposal of the Government." }

/-- Constitution, article 63: general instructions. -/
def a63general : Cite :=
  { source := "ZZ", provision := "constitution/63", version := "2001-01-01", language := "en"
    quote := "The Minister of Justice may give the Prosecutor General general instructions on \
      prosecution policy, in writing." }

/-- Constitution, article 63: no instructions in a case. -/
def a63case : Cite :=
  { source := "ZZ", provision := "constitution/63", version := "2001-01-01", language := "en"
    quote := "No one may instruct the Prosecutor General in a particular case." }

/-- A judge of the Supreme Court's term, the one every route to the bench gives, ending also with
the Government that proposed the Prosecutor General. The outcome of the apex-court answer, or of
its term, is kept whole when it is not determined. -/
def prosecutorTerm : Local → Outcome Tenure := fun l =>
  ((l.apex.bind (·.tenure)).map fun t =>
    { term := t.term, retirement := t.retirement, limit := t.limit
      endsWith := some .cabinet }).cite [a61, a61government]

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "prosecutor-general"
        summary := "The Prosecutor General, head of the public prosecution service."
        basis := [a60, a60appoint, a61, a61government, a62, a63general, a63case]
        outcome := fun _ l =>
          .determined
            { appointment :=
                { nominate := .determined (.only [.actor .cabinet]) [a60appoint]
                  appoint := .determined [.consultation .judicialCouncil, .decision .headOfState]
                    [a60appoint]
                  confirm := .determined [] [a60appoint]
                  term := prosecutorTerm l
                  remove := .determined
                    [.forCause [.initiative [.actor .cabinet], .decision .headOfState]] [a62] }
              inCase := .determined [] [a63case]
              general := .determined [.minister] [a63general] }
            [a60, a60appoint, a61, a61government, a62, a63general, a63case] } }

/-- Zedland's chief-prosecutor cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    needs := [apexCourt]
    Local := Local
    fromStandard := fun _ given => { apex := given.1 }
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovProsecutionChief
