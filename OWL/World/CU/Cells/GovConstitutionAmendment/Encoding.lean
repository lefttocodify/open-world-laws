import OWL.World.CU.Cells.GovConstitutionAmendment.Local

/-!
# Cuba's constitutional amendment: the encoding

Article 226 of the Constitution of 2019 lets only the Asamblea Nacional del Poder Popular reform it,
by a named vote of at least two thirds of all its members. Article 228 adds a referendum for the
matters it names, and article 229 takes two pronouncements out of any reform. From 13 July 2019
article 256 of Ley 127/2019 speaks of that referendum. From 16 January 2020 Ley 131/2019 repeats
the vote and the referendum in its articles 248 and 249, and bars a reform during exceptional and
disaster situations and one that was already rejected. Before that day no text read says
whether a reform can go on during those situations, and article 80 of the Assembly's rules of 1996
adds to article 228 a total reform and, for the matters it names, how the majority is counted.
-/

namespace OWL.World.CU.Cells.GovConstitutionAmendment

open OWL OWL.Topics.Gov.Constitution.Amendment.V1

/-- Constitution, article 226: the Assembly's vote. -/
def c226 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-226", version := "2019-04-10"
    language := "es"
    quote := "Esta Constitución solo puede ser reformada por la Asamblea Nacional del Poder \
      Popular mediante acuerdo adoptado, en votación nominal, por una mayoría no inferior a las \
      dos terceras partes del número total de sus integrantes." }

/-- Constitution, article 218, second paragraph: the Consejo de Defensa Nacional takes on the powers
of the State's organs, save the constituent power. -/
def c218 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-218", version := "2019-04-10"
    language := "es"
    quote := "Durante las situaciones excepcionales y de desastre dirige al país y asume las \
      atribuciones que le corresponden a los órganos del Estado, con excepción de la facultad \
      constituyente." }

/-- Constitution, article 222: the law regulates the effects of the exceptional situations. -/
def c222 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-222", version := "2019-04-10"
    language := "es"
    quote := "La ley regula la forma en que se declaran las situaciones excepcionales, sus \
      efectos y terminación." }

/-- Constitution, article 223: the law regulates the effects of the disaster situations. -/
def c223 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-223", version := "2019-04-10"
    language := "es"
    quote := "La ley regula lo concerniente al establecimiento, efectos y terminación de las \
      situaciones de desastre." }

/-- Constitution, article 228: the matters whose reform the voters ratify too. -/
def c228 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-228", version := "2019-04-10"
    language := "es"
    quote := "Cuando la reforma se refiera a la integración y funciones de la Asamblea Nacional \
      del Poder Popular o del Consejo de Estado, a las atribuciones o al período de mandato del \
      Presidente de la República, a los derechos, deberes y garantías consagrados en la \
      Constitución, se requiere, además, la ratificación por el voto favorable de la mayoría de \
      los electores en referendo convocado a tales efectos." }

/-- Constitution, article 229: the two pronouncements that can never be reformed. -/
def c229 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-229", version := "2019-04-10"
    language := "es"
    quote := "En ningún caso resultan reformables los pronunciamientos sobre la irrevocabilidad \
      del sistema socialista establecido en el Artículo 4, y la prohibición de negociar bajo las \
      circunstancias previstas en el inciso a) del Artículo 16." }

/-- Ley 72/1992, article 162: in the referendum the citizens with the right to vote say whether they
ratify the reforms of the Constitution that need it. -/
def e162 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-162", version := "1992-11-02"
    language := "es"
    quote := "Por medio del referendo que convoca la Asamblea Nacional del Poder Popular, los \
      ciudadanos con derecho electoral, expresan si ratifican o no los proyectos de leyes de \
      Reforma Constitucional que según la Constitución requieren ser sometidos a ese proceso y \
      otros proyectos de disposiciones jurídicas que acuerde la propia Asamblea." }

/-- Reglamento of the Assembly of 1996, article 80, second paragraph: the reforms that need a
referendum too, and the majority that ratifies them. -/
def r80 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-80", version := "1996-12-27"
    language := "es"
    quote := "Si la reforma es total, o se refiere a la integración y facultades de la Asamblea \
      Nacional o de su Consejo de Estado, o a derechos y deberes consagrados en la Constitución, \
      requiere además, su ratificación por el voto favorable de la mayoría de los ciudadanos con \
      derecho electoral, en referendo convocado al efecto por la propia Asamblea." }

/-- Ley 75/1994, article 13: special legislation applies during the exceptional situations. -/
def d13 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-13", version := "1995-02-24"
    language := "es"
    quote := "Durante las situaciones excepcionales, se aplica la legislación especial \
      establecida" }

/-- Ley 75/1994, article 25: the Consejo de Defensa Nacional is the highest organ during them. -/
def d25 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-25", version := "1995-02-24"
    language := "es"
    quote := "El Consejo de Defensa Nacional durante las situaciones excepcionales es el máximo \
      órgano de poder estatal y político" }

/-- Ley 127/2019, article 256: in the referendum the citizens with the right to vote ratify the
reform of article 228. -/
def l256 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-256", version := "2019-07-13"
    language := "es"
    quote := "El Referendo se convoca por la Asamblea Nacional del Poder Popular; en este los \
      ciudadanos con derecho electoral, mediante el voto libre, igual, directo y secreto expresan \
      si ratifican, aprueban, modifican o derogan determinada disposición jurídica, o ratifican \
      la reforma constitucional a que se refiere el artículo 228 de la Constitución de la \
      República." }

/-- Ley 131/2019, article 236.2: no constituent power during the exceptional situations. -/
def l236 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-236", version := "2020-01-16"
    language := "es"
    quote := "Durante las situaciones excepcionales y de desastre, la potestad constituyente no \
      puede ejercerse." }

/-- Ley 131/2019, article 248.1: the Assembly's vote on the reform. -/
def l248 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-248", version := "2020-01-16"
    language := "es"
    quote := "La Asamblea Nacional, al adoptar el acuerdo que decide sobre la pertinencia de la \
      Reforma Constitucional lo realiza mediante votación nominal, acordado por una mayoría no \
      inferior a las dos terceras partes del número total de sus integrantes." }

/-- Ley 131/2019, article 248.2: a rejected request is not taken up again. -/
def l248again : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-248", version := "2020-01-16"
    language := "es"
    quote := "Si la decisión adoptada fuere la de rechazar la solicitud de reforma \
      constitucional, la misma no será aceptada nuevamente a trámites, aun cuando se interese por \
      otros actores con similares objetivos." }

/-- Ley 131/2019, article 249: the referendum of article 228, called by the Assembly itself. -/
def l249 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-249", version := "2020-01-16"
    language := "es"
    quote := "De conformidad con lo establecido en el artículo 228 de la Constitución de la \
      República, si la reforma se refiere a la integración y funciones de la Asamblea Nacional \
      del Poder Popular o del Consejo de Estado, a las atribuciones o al período de mandato del \
      presidente de la República, a los derechos, deberes y garantías consagrados en la \
      Constitución, se requiere, además, la ratificación por el voto favorable de la mayoría de \
      los electores en referendo convocado al efecto por la propia Asamblea." }

/-- At least two thirds of all the members. -/
def twoThirds : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- The Assembly adopts the reform by two thirds of all its members. -/
def assemblyVote : Step := .vote .legislature [twoThirds]

/-- More than half of all who have the right to vote. -/
def halfOfVoters : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .registeredVoters, bound := .moreThan }

/-- The voters ratify the reform by more than half of all who have the right to vote. -/
def referendum : Step := .vote .electorate [halfOfVoters]

/-- Article 228 does not say of whom its majority of the voters is counted, and article 80 of the
rules of 1996 says it only until 15 January 2020 and for the matters it names. -/
def voters : Blocker :=
  .human c228 "la mayoría de los electores"
    "Whether the majority of the voters is more than half of all who have the right to vote, or \
      more than half of those who vote in the referendum. No text read says which for this matter \
      on this day. The rest of the answer is settled: first the Assembly adopts the reform by at \
      least two thirds of all its members, and then the voters ratify it in a referendum."

/-- Until Ley 131/2019: no text read says whether the Assembly can use the constituent power, which
the Consejo de Defensa Nacional does not take, while an exceptional or disaster situation lasts. -/
def meanwhile : Blocker :=
  .human c218 "con excepción de la facultad constituyente"
    "Whether the Asamblea Nacional del Poder Popular can adopt a reform of the Constitution while \
      an exceptional or disaster situation lasts, before Ley 131/2019. Article 218 keeps the \
      constituent power from the Consejo de Defensa Nacional, which can mean that the Assembly \
      goes on using it, or that no one does until the situation ends. Ley 75/1994, de la Defensa \
      Nacional, makes that council the highest organ of the State then, and does not speak of a \
      reform."

/-- Until Ley 131/2019: the laws on these situations that Ley 75/1994 is not, and that the mirror
does not hold. -/
def situations : Blocker :=
  .gap "the special legislation that article 13 of Ley 75/1994 applies during the exceptional \
    situations, and the law that regulates the disaster situations under article 223 of the \
    Constitution, as in force from 10 April 2019 to 15 January 2020, which the text mirror does \
    not hold: whether the Asamblea Nacional del Poder Popular can adopt a reform of the \
    Constitution while one of those situations lasts"

/-- Article 229 lets no reform touch its two pronouncements, which the topic's answer has no form
for. -/
def never : Blocker :=
  .human c229 "En ningún caso resultan reformables"
    "Article 229 lets no reform touch these two pronouncements, so no steps can adopt one. The \
      text gives that answer, and the topic's answer, a list of steps, has no form for it. Core \
      has no kind for an answer the text gives and a cell cannot write, so `human` stands in for \
      it."

/-- Article 236.2 of Ley 131/2019 stops every reform for a time, which the topic's answer has no
form for. -/
def suspended : Blocker :=
  .human l236 "la potestad constituyente no puede ejercerse"
    "Article 236.2 lets no one use the constituent power during the exceptional and disaster \
      situations, so no steps can adopt a reform while one lasts. The text gives that answer, and \
      the topic's answer, a list of steps, has no form for it. Core has no kind for an answer the \
      text gives and a cell cannot write, so `human` stands in for it."

/-- Article 248.2 of Ley 131/2019 stops a request already rejected, which the topic's answer has no
form for. -/
def refused : Blocker :=
  .human l248again "no será aceptada nuevamente a trámites"
    "Article 248.2 does not let a request of reform that the Assembly rejected be taken up again, \
      even at the instance of others with similar aims, and gives no day on which that ends, so no \
      steps can adopt one. The text gives that answer, and the topic's answer, a list of steps, \
      has no form for it. Core has no kind for an answer the text gives and a cell cannot write, \
      so `human` stands in for it. When the aims are similar is for a person to judge."

/-- Article 229: a reform of a pronouncement that can never be reformed. -/
def unamendable : Exception Local Answer :=
  { name := "unamendable"
    summary := "The reform touches the pronouncement that the socialist system is irrevocable, or \
      the ban on negotiating under aggression, threat or coercion."
    basis := [c229]
    applies := fun _ l => l.unamendable
    outcome := fun _ _ => .undetermined [never] }

/-- Until Ley 131/2019: a reform during an exceptional or disaster situation, whose effects articles
222 and 223 leave to the law. -/
def exceptionalUnread : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "The reform would be adopted during an exceptional situation or a disaster \
      situation, before Ley 131/2019."
    basis := [c218, c222, c223, d13, d25]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ => .undetermined [meanwhile, situations] }

/-- Until Ley 131/2019, article 80 of the rules of 1996: a total reform, or one of a matter that it
names, is ratified by the majority of all who have the right to vote. -/
def rules : Exception Local Answer :=
  { name := "rules-of-1996"
    summary := "The reform is total, or refers to a matter that article 80 of the Assembly's rules \
      of 1996 names, before Ley 131/2019."
    basis := [c226, c228, r80]
    applies := fun _ l => l.rulesOf1996
    outcome := fun _ _ =>
      .determined { steps := [assemblyVote, referendum] } [c226, c228, r80] }

/-- Article 236.2 of Ley 131/2019: a reform during an exceptional or disaster situation. -/
def exceptional : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "The reform would be adopted during an exceptional situation or a disaster \
      situation."
    basis := [l236]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ => .undetermined [suspended] }

/-- Article 248.2 of Ley 131/2019: a reform whose request the Assembly already rejected. -/
def rejected : Exception Local Answer :=
  { name := "rejected-before"
    summary := "The Assembly already rejected the request of reform, or one with similar aims."
    basis := [l248again]
    applies := fun _ l => l.rejectedBefore
    outcome := fun _ _ => .undetermined [refused] }

/-- A pronouncement that is reformable "en ningún caso" is not so by a referendum either. -/
def neverOverReferendum : Precedence :=
  { prevails := "unamendable", over := "referendum-matter", basis := [c229] }

/-- "En ningún caso" holds for a reform that the rules of 1996 send to a referendum too. -/
def neverOverRules : Precedence :=
  { prevails := "unamendable", over := "rules-of-1996", basis := [c229] }

/-- "En ningún caso" holds during an exceptional situation too, and after it. -/
def neverOverExceptional : Precedence :=
  { prevails := "unamendable", over := "exceptional-situation", basis := [c229] }

/-- "En ningún caso" holds whether or not a request was rejected before. -/
def neverOverRejected : Precedence :=
  { prevails := "unamendable", over := "rejected-before", basis := [c229] }

/-- Until Ley 131/2019: whether any reform can go on in such a situation, which is left to the law,
comes before how the voters ratify it. -/
def unreadOverReferendum : Precedence :=
  { prevails := "exceptional-situation", over := "referendum-matter", basis := [c222, c223] }

/-- The same, for a reform that article 80 of the rules of 1996 sends to a referendum. -/
def unreadOverRules : Precedence :=
  { prevails := "exceptional-situation", over := "rules-of-1996", basis := [c222, c223] }

/-- The majority that article 80 of the rules of 1996 asks for meets article 228 on either count, so
a reform in both classes needs that one. -/
def rulesOverReferendum : Precedence :=
  { prevails := "rules-of-1996", over := "referendum-matter", basis := [r80] }

/-- While the constituent power cannot be used, no matter can be reformed, with a referendum or
without one. -/
def exceptionalOverReferendum : Precedence :=
  { prevails := "exceptional-situation", over := "referendum-matter", basis := [l236] }

/-- While the constituent power cannot be used, no request can be decided, a new one or one rejected
before. -/
def exceptionalOverRejected : Precedence :=
  { prevails := "exceptional-situation", over := "rejected-before", basis := [l236] }

/-- A request that is not taken up again reaches neither the Assembly's vote nor the referendum. -/
def rejectedOverReferendum : Precedence :=
  { prevails := "rejected-before", over := "referendum-matter", basis := [l248again] }

/-- The rule from 10 April 2019, when the Constitution came into force. -/
def since2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "assembly-vote"
        summary := "A reform of a matter that no special rule protects, under the Constitution."
        basis := [c226]
        outcome := fun _ _ => .determined { steps := [assemblyVote] } [c226] }
    exceptions :=
      [{ name := "referendum-matter"
         summary := "The reform refers to a matter that article 228 names and article 80 of the \
           rules of 1996 does not, before Ley 127/2019."
         basis := [c226, c228, e162]
         applies := fun _ l => l.referendumMatter
         outcome := fun _ _ => .undetermined [voters] },
       rules, unamendable, exceptionalUnread]
    precedence :=
      [neverOverReferendum, neverOverRules, neverOverExceptional, unreadOverReferendum,
       unreadOverRules, rulesOverReferendum] }

/-- The rule from 13 July 2019, when Ley 127/2019 came into force. -/
def sinceElectoralLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 7, day := 13 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "assembly-vote"
        summary := "A reform of a matter that no special rule protects, under the Constitution."
        basis := [c226]
        outcome := fun _ _ => .determined { steps := [assemblyVote] } [c226] }
    exceptions :=
      [{ name := "referendum-matter"
         summary := "The reform refers to a matter that article 228 names and article 80 of the \
           rules of 1996 does not, under Ley 127/2019."
         basis := [c226, c228, l256]
         applies := fun _ l => l.referendumMatter
         outcome := fun _ _ => .undetermined [voters] },
       rules, unamendable, exceptionalUnread]
    precedence :=
      [neverOverReferendum, neverOverRules, neverOverExceptional, unreadOverReferendum,
       unreadOverRules, rulesOverReferendum] }

/-- The rule from 16 January 2020, when Ley 131/2019 came into force. -/
def sinceAssemblyLaw : Rule Local Answer :=
  { inForce := { start := { year := 2020, month := 1, day := 16 } }
    general :=
      { name := "assembly-vote"
        summary := "A reform of a matter that no special rule protects, under the Constitution and \
          Ley 131/2019."
        basis := [c226, l248]
        outcome := fun _ _ => .determined { steps := [assemblyVote] } [c226, l248] }
    exceptions :=
      [{ name := "referendum-matter"
         summary := "The reform refers to a matter that article 228 names, under Ley 127/2019 and \
           Ley 131/2019."
         basis := [c226, c228, l256, l248, l249]
         applies := fun _ l => l.referendumMatter
         outcome := fun _ _ => .undetermined [voters] },
       unamendable, exceptional, rejected]
    precedence :=
      [neverOverReferendum, neverOverExceptional, neverOverRejected, exceptionalOverReferendum,
       exceptionalOverRejected, rejectedOverReferendum] }

/-- Cuba's constitutional amendment cell. The standard question is about a provision that no special
rule protects, on an ordinary day, with no request rejected before. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ =>
      { referendumMatter := false, unamendable := false, exceptional := false
        rejectedBefore := false, rulesOf1996 := false }
    versions := [since2019, sinceElectoralLaw, sinceAssemblyLaw] }

end OWL.World.CU.Cells.GovConstitutionAmendment
