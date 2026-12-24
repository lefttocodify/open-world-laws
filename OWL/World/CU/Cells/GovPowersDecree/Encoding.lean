import OWL.World.CU.Cells.GovPowersDecree.Local

/-!
# Cuba's decree: the encoding

No text in the mirror gives Cuba's executive a power to make decrees with the force of an act. The
Council of Ministers issues its decrees under the laws in force (Constitution, article 137 o), and
those of the President of the Republic may be suspended where they contradict the laws (articles
128 ñ and 122 h). The decree-laws are the Consejo de Estado's (article 122 c). It is an organ of
the National Assembly, which represents it between its sessions (article 107), and no member of
the Council of Ministers may sit on it (article 121).

During an exceptional or disaster situation the Consejo de Defensa Nacional, which the President
of the Republic chairs, takes on the powers of every organ of the State but the constituent one
(article 218). Whether the legislature must then approve what it makes is left to a person, with a
gap.
-/

namespace OWL.World.CU.Cells.GovPowersDecree

open OWL OWL.Topics.Gov.Powers.Decree.V1

/-- Constitution, article 103: the Assembly alone has legislative power. -/
def c103 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-103", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular es el único órgano con potestad \
      constituyente y legislativa en la República." }

/-- Constitution, article 107: the Consejo de Estado is the Assembly's organ between sessions. -/
def c107 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-107", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular elige, de entre sus diputados, al Consejo de \
      Estado, órgano que la representa entre uno y otro período de sesiones, ejecuta sus acuerdos \
      y cumple las demás funciones que la Constitución y la ley le atribuyen." }

/-- Constitution, article 121: no member of the Council of Ministers sits on the Consejo de
Estado. -/
def c121 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-121", version := "2019-04-10"
    language := "es"
    quote := "No pueden integrar el Consejo de Estado los miembros del Consejo de Ministros" }

/-- Constitution, article 122 c): the decree-laws are the Consejo de Estado's. -/
def c122make : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-122", version := "2019-04-10"
    language := "es"
    quote := "dictar decretos-leyes y acuerdos" }

/-- Constitution, article 122 h): presidential decrees and decrees that contradict the laws may be
suspended. -/
def c122suspend : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-122", version := "2019-04-10"
    language := "es"
    quote := "suspender los decretos presidenciales, decretos, acuerdos y demás disposiciones que \
      contradigan la Constitución y las leyes" }

/-- Constitution, article 128 ñ): the President of the Republic issues presidential decrees. -/
def c128 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-128", version := "2019-04-10"
    language := "es"
    quote := "dictar, en el ejercicio de sus atribuciones, decretos presidenciales y otras \
      disposiciones" }

/-- Constitution, article 133: the Council of Ministers is the highest executive organ. -/
def c133 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-133", version := "2019-04-10"
    language := "es"
    quote := "El Consejo de Ministros es el máximo órgano ejecutivo y administrativo y constituye \
      el Gobierno de la República." }

/-- Constitution, article 137 o): the Council of Ministers issues decrees under the laws in
force. -/
def c137 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-137", version := "2019-04-10"
    language := "es"
    quote := "dictar decretos y acuerdos sobre la base y en cumplimiento de las leyes vigentes y \
      controlar su ejecución" }

/-- Constitution, article 218: the Consejo de Defensa Nacional takes on the powers of the organs of
the State. -/
def c218 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-218", version := "2019-04-10"
    language := "es"
    quote := "Durante las situaciones excepcionales y de desastre dirige al país y asume las \
      atribuciones que le corresponden a los órganos del Estado, con excepción de la facultad \
      constituyente." }

/-- Constitution, article 219: the President of the Republic chairs the Consejo de Defensa
Nacional. -/
def c219 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-219", version := "2019-04-10"
    language := "es"
    quote := "El Consejo de Defensa Nacional está integrado por el Presidente de la República, que \
      lo preside" }

/-- Ley 75/1994, article 12: which measures lapse with the exceptional situation unless they are
ratified. -/
def d12 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-12", version := "1995-02-24"
    language := "es"
    quote := "Las medidas establecidas por las autoridades facultadas por el Consejo de Defensa \
      Nacional durante las situaciones excepcionales, pierden su vigencia al declararse \
      terminadas. No obstante, cuando se considere necesario que continúen surtiendo efecto, \
      deben ser ratificadas con ese propósito por la Asamblea Nacional del Poder Popular o por el \
      Consejo de Estado." }

/-- Ley 131/2019, article 236.1: the Assembly and the Consejo de Estado cease in their functions. -/
def l236 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-236", version := "2020-01-16"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular y el Consejo de Estado cesan en sus \
      funciones, al decretarse las situaciones excepcionales y de desastres, de conformidad con \
      lo previsto en la Constitución de la República y asume sus funciones el Consejo de Defensa \
      Nacional." }

/-- Ley 131/2019, article 236.2: no constituent power during such a situation. -/
def l236constituent : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-236", version := "2020-01-16"
    language := "es"
    quote := "Durante las situaciones excepcionales y de desastre, la potestad constituyente no \
      puede ejercerse." }

/-- Ley 131/2019, article 252: the Consejo de Estado is the Assembly's organ. -/
def l252 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-252", version := "2020-01-16"
    language := "es"
    quote := "es el órgano de la Asamblea Nacional del Poder Popular que la representa entre uno y \
      otro período de sesiones" }

/-- Ley 131/2019, article 263: the Consejo de Estado may change laws by decree-law. -/
def l263 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-263", version := "2020-01-16"
    language := "es"
    quote := "El Consejo de Estado con carácter excepcional, mediante decretos-leyes puede \
      modificar las leyes, excepto aquellas referidas a derechos, deberes y garantías \
      constitucionales o a la integración y funcionamiento de los órganos superiores del Estado." }

/-- Whether what the Consejo de Defensa Nacional makes itself needs a ratification to outlast the
situation. -/
def ratification : Blocker :=
  .human d12 "deben ser ratificadas con ese propósito"
    "Whether a provision that the Consejo de Defensa Nacional makes itself must be ratified by the \
    National Assembly or the Consejo de Estado to stay in force once the exceptional situation \
    ends. Article 12 of the Ley No. 75 speaks of the measures of the authorities that the Council \
    empowers, and article 10 treats the Council's own provisions apart, so they can be read to \
    need no ratification. But article 12 can also be read to reach the whole of what is laid down \
    under the Council during the situation. No provision read has the legislature approve either \
    kind while the situation lasts."

/-- The rules on the Consejo de Defensa Nacional and on disaster situations that the mirror does not
hold. -/
def councilRules : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, De la \
    Defensa Nacional, has the Consejo de Estado approve, and the law on the situations of \
    disaster that article 223 of the Constitution calls for, so far as each is in force on or \
    after 10 April 2019: whether they say that the legislature must approve what the Consejo de \
    Defensa Nacional makes during an exceptional or disaster situation, and which the text mirror \
    does not hold"

/-- Where the law was searched for a power of the executive to make decrees with the force of an
act, and for what. -/
abbrev searches : List String :=
  ["text mirror, CU at 54cce84, all 45 norms, every provision and wording: decreto-ley, \
    decretos-leyes, decreto ley, decreto presidencial, decretos presidenciales, dictar decretos, \
    fuerza de ley, rango de ley, fuerza legal, potestad legislativa, facultad legislativa, \
    legislación delegada, delegación legislativa, se faculta al Consejo de Ministros, faculta al \
    Presidente",
   "text mirror, CU at 54cce84, all 45 norms, every provision and wording: situación excepcional, \
    situación de desastre, estado de emergencia, Consejo de Defensa Nacional"]

/-- The Constitution, before Ley 131/2019: an exceptional or disaster situation. -/
def exceptionalBefore : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "A decree made while an exceptional or disaster situation is in force, before Ley \
      131/2019."
    basis := [c103, c218, c219, d12]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { make := .determined [.decision (.other "Consejo de Defensa Nacional")] [c103, c218, c219]
          matters := .determined (.allBut [.constitution .anyPart]) [c218]
          approve := .undetermined [ratification, councilRules] }
        [c103, c218, c219] }

/-- Since Ley 131/2019: an exceptional or disaster situation. -/
def exceptionalSince : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "A decree made while an exceptional or disaster situation is in force, under Ley \
      131/2019."
    basis := [c103, c218, c219, d12, l236, l236constituent]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { make := .determined [.decision (.other "Consejo de Defensa Nacional")]
            [c103, c218, c219, l236]
          matters := .determined (.allBut [.constitution .anyPart]) [c218, l236constituent]
          approve := .undetermined [ratification, councilRules] }
        [c103, c218, c219, l236, l236constituent] }

/-- The rule from 10 April 2019, when the Constitution came into force. -/
def since2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "no-executive-decree"
        summary := "A decree of the executive in ordinary times, before Ley 131/2019."
        basis := [c133, c137, c128, c122suspend, c122make, c107, c121]
        searched := searches
        outcome := fun _ _ =>
          .noRule searches [c133, c137, c128, c122suspend, c122make, c107, c121] }
    exceptions := [exceptionalBefore] }

/-- The rule from 16 January 2020, when Ley 131/2019 came into force. -/
def sinceLaw131 : Rule Local Answer :=
  { inForce := { start := { year := 2020, month := 1, day := 16 } }
    general :=
      { name := "no-executive-decree"
        summary := "A decree of the executive in ordinary times, under Ley 131/2019."
        basis := [c133, c137, c128, c122suspend, c122make, c107, c121, l252, l263]
        searched := searches
        outcome := fun _ _ =>
          .noRule searches [c133, c137, c128, c122suspend, c122make, c107, c121, l252, l263] }
    exceptions := [exceptionalSince] }

/-- Cuba's decree cell. The standard question asks about ordinary times. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => { exceptional := false }
    versions := [since2019, sinceLaw131] }

end OWL.World.CU.Cells.GovPowersDecree
