import OWL.World.CU.Cells.GovPartiesPluralism.Local

/-!
# Cuba's party pluralism: the encoding

Article 5 of the Constitution of 2019 names one party, the Partido Comunista de Cuba, as "único"
and as the leading political force of society and of the State, so the headline is a single named
party.

Article 5 also gives two kinds on the checklist: the ideology of the one party, and its place as
the leading force. The other five rest on searches, which take in both penal codes: the Ley No.
62/1987 until 28 November 2022, and the Ley No. 151/2022 from the next day. The change of code
changes neither the answer nor its citation, so there is one version. The cell reads the Ley No.
54 on associations, and the emergency rule on the right of association, as not reaching a
political party: `NOTES.md` gives the other reading.
-/

namespace OWL.World.CU.Cells.GovPartiesPluralism

open OWL OWL.Topics.Gov.Parties.Pluralism.V1

/-- Constitution, article 5: one party, its ideology and its place as the leading force. -/
def c5 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-5", version := "2019-04-10"
    language := "es"
    quote := "El Partido Comunista de Cuba, único, martiano, fidelista, marxista y leninista, \
      vanguardia organizada de la nación cubana, sustentado en su carácter democrático y la \
      permanente vinculación con el pueblo, es la fuerza política dirigente superior de la \
      sociedad y del Estado." }

/-- Where the law was searched for kinds of party that may not be formed, and for what. -/
abbrev bannedSearches : List String :=
  ["text mirror, CU at 22fbaa7, the 63 norms, every provision and wording: partido, \
    organización política, pluripartid, multipartid, étnic, regionalis, separatis, racis, fascis, \
    clandestin, proscri",
   "text mirror, CU at 22fbaa7, Ley 54/1985, every provision, and Ley 62/1987 and Ley \
    151/2022, every provision that has asocia"]

/-- Where the law was searched for a front or coalition every party must join, and for what. -/
abbrev frontSearches : List String :=
  ["text mirror, CU at 22fbaa7, the 63 norms, every provision and wording: partido, coalici, \
    alianza, federaci, and frente before de, del, patri, nacional, amplio, único or popular"]

/-- Where the law was searched for what a party needs to be registered, and for what. -/
abbrev registrationSearches : List String :=
  ["text mirror, CU at 22fbaa7, the 63 norms, every provision and wording: partido, and inscri, \
    registr or autoriz near organización política or asociación",
   "text mirror, CU at 22fbaa7, Ley 54/1985, every provision"]

/-- Where the law was searched for the grounds on which a party may be dissolved, and for
what. -/
abbrev dissolutionSearches : List String :=
  ["text mirror, CU at 22fbaa7, the 63 norms, every provision and wording: partido, disol, \
    disuel, and extin or prohib near organización política",
   "text mirror, CU at 22fbaa7, Ley 54/1985, every provision, Ley 59/1987, articles 39 to 44, \
    Ley 62/1987, articles 16 and 28, and Ley 151/2022, articles 19, 32, 61, 83 and 87"]

/-- Where the law was searched for the suspension of parties under emergency law, and for
what. -/
abbrev emergencySearches : List String :=
  ["text mirror, CU at 22fbaa7, the 63 norms, every provision and wording: partido, and suspen \
    near organización política, asociación or partido",
   "text mirror, CU at 22fbaa7, the Constitution, articles 217 to 225, Ley 75/1994, every \
    provision: partido, asociaci, organizaci, suspen"]

/-- Every kind on the checklist, found or searched for. -/
def conditions : Kind → Accounted
  | .requiredIdeology => .found .narrows [c5]
  | .leadingParty => .found .narrows [c5]
  | .bannedKinds => .searched bannedSearches
  | .compulsoryFront => .searched frontSearches
  | .registrationThreshold => .searched registrationSearches
  | .dissolutionGrounds => .searched dissolutionSearches
  | .emergencySuspension => .searched emergencySearches

/-- The Constitution of 2019, from its first day. -/
def since2019 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 4, day := 10 } }
    general :=
      { name := "partido"
        summary := "Any party, under the Constitution of 2019."
        basis := [c5]
        outcome := fun _ _ =>
          .determined
            { headline := .determined .single [c5]
              conditions := conditions
              effective := .determined .single [c5] }
            [c5] } }

/-- Cuba's party pluralism cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2019] }

end OWL.World.CU.Cells.GovPartiesPluralism
