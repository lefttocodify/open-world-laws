import OWL.World.ES.Cells.CivicCitizenshipByBirth.Local

/-!
# Spain's citizenship by birth: the encoding

Article 11.1 of the Constitution leaves nationality to the law, and article 17 of the Civil Code
says who is Spanish at birth. The cell covers from 29 December 1978, the Constitution's first day
in the text mirror, in three versions, one for each wording of article 17 in force since then.

- From 29 December 1978, article 17 as worded in 1954: the child of a Spanish father is Spanish;
  the child of a Spanish mother and a foreign father only when the child does not take the
  father's nationality; and a child born in Spain to foreign parents when both were born in Spain
  and lived there at the birth. Whether that condition on the mother's child survived the
  Constitution is left to a person, and the law of the father's nationality is a fact the
  question does not give.
- From 19 August 1982: the child of a Spanish father or mother, and a child born in Spain to
  foreign parents when one of them was born in Spain too.
- From 7 January 1991: the same two rules, in new words.

Each wording gives a different answer to some classes, each an exception on a fact of `Local`:

- in every wording, a child born in Spain to a foreign parent in the diplomatic service there,
  and from 1982 in the consular service too, gets nothing from birth in Spain;
- until 18 August 1982, the child of a Spanish mother who, it is known, does not follow the
  foreign father's nationality is Spanish;
- from 7 January 1991, a filiation or a birth in Spain determined after the age of eighteen does
  not by itself make the person Spanish: article 17.2 gives an option instead.

For the standard child, birth in Spain is `conditional` in every wording.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipByBirth

open OWL OWL.Topics.Civic.Citizenship.ByBirth.V1

/-- Constitution, article 11.1: the law governs nationality. -/
def law : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-11", version := "1978-12-29"
    language := "es"
    quote := "1. La nacionalidad española se adquiere, se conserva y se pierde de acuerdo con lo \
      establecido por la ley." }

/-- Constitution, article 14: equality before the law. -/
def equality : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-14", version := "1978-12-29"
    language := "es"
    quote := "Los españoles son iguales ante la ley, sin que pueda prevalecer discriminación \
      alguna por razón de nacimiento, raza, sexo, religión, opinión o cualquier otra condición o \
      circunstancia personal o social." }

/-- Constitution, repealing provision, paragraph 3: what is opposed to it is repealed. -/
def repealing : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-derogatoria", version := "1978-12-29"
    language := "es"
    quote := "3. Asimismo quedan derogadas cuantas disposiciones se opongan a lo establecido en \
      esta Constitución." }

/-- Civil Code, article 17, «Primero», as worded in 1954: the child of a Spanish father. -/
def father1954 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-17", version := "1954-08-05"
    language := "es"
    quote := "Primero. Los hijos de padre español." }

/-- Civil Code, article 17, «Segundo», as worded in 1954: the child of a Spanish mother. -/
def mother1954 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-17", version := "1954-08-05"
    language := "es"
    quote := "Segundo. Los hijos de madre española aunque el padre sea extranjero, cuando no sigan \
      la nacionalidad del padre." }

/-- Civil Code, article 17, «Tercero», as worded in 1954: birth in Spain. -/
def soil1954 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-17", version := "1954-08-05"
    language := "es"
    quote := "Tercero. Los nacidos en España de padres extranjeros, si éstos hubieran nacido en \
      España y en ella estuviesen domiciliados al tiempo del nacimiento. Exceptúanse los hijos de \
      extranjeros adscritos al servicio diplomático." }

/-- Civil Code, article 17, «Tercero», as worded in 1954: the children of foreign diplomats are
excepted. -/
def diplomats1954 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-17", version := "1954-08-05"
    language := "es"
    quote := "Exceptúanse los hijos de extranjeros adscritos al servicio diplomático." }

/-- Civil Code, article 17.1, as worded on 19 August 1982: the child of a Spanish parent. -/
def descent1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-17", version := "1982-08-19"
    language := "es"
    quote := "1. Los hijos de padre o madre españoles." }

/-- Civil Code, article 17.2, as worded on 19 August 1982: birth in Spain. -/
def soil1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-17", version := "1982-08-19"
    language := "es"
    quote := "2. Los nacidos en España de padres extranjeros si, al menos uno de éstos, hubiera \
      nacido también en España. Se exceptúan los hijos de padre o madre extranjeros adscritos al \
      servicio diplomático o consular." }

/-- Civil Code, article 17.2, as worded on 19 August 1982: the children of foreign diplomatic or
consular staff are excepted. -/
def service1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-17", version := "1982-08-19"
    language := "es"
    quote := "Se exceptúan los hijos de padre o madre extranjeros adscritos al servicio \
      diplomático o consular." }

/-- Civil Code, article 17.1 a), as worded on 7 January 1991: the child of a Spanish parent. -/
def descent1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-17", version := "1991-01-07"
    language := "es"
    quote := "a) Los nacidos de padre o madre españoles." }

/-- Civil Code, article 17.1 b), as worded on 7 January 1991: birth in Spain. -/
def soil1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-17", version := "1991-01-07"
    language := "es"
    quote := "b) Los nacidos en España de padres extranjeros si, al menos, uno de ellos hubiera \
      nacido también en España. Se exceptúan los hijos de funcionario diplomático o consular \
      acreditado en España." }

/-- Civil Code, article 17.1 b), as worded on 7 January 1991: the children of a diplomatic or
consular official accredited in Spain are excepted. -/
def service1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-17", version := "1991-01-07"
    language := "es"
    quote := "Se exceptúan los hijos de funcionario diplomático o consular acreditado en España." }

/-- Civil Code, article 17.2, as worded on 7 January 1991: a filiation or a birth in Spain
determined after eighteen. -/
def late1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-17", version := "1991-01-07"
    language := "es"
    quote := "2. La filiación o el nacimiento en España, cuya determinación se produzca después \
      de los dieciocho años de edad, no son por sí solos causa de adquisición de la nacionalidad \
      española. El interesado tiene entonces derecho a optar por la nacionalidad española de \
      origen en el plazo de dos años a contar desde aquella determinación." }

/-- The fact on which the child of a Spanish mother and a foreign father turns under article 17,
«Segundo», as worded in 1954. -/
def fatherLaw : Blocker :=
  .fact "whether the law of the foreign father's nationality gives the child that nationality: \
    article 17, «Segundo», of the Civil Code as worded in 1954 makes the child of a Spanish \
    mother and a foreign father Spanish only «cuando no sigan la nacionalidad del padre»"

/-- Whether the Constitution repealed that condition from its first day. -/
def repealed : Blocker :=
  .human repealing "se opongan a lo establecido en esta Constitución"
    "Whether the condition of article 17, «Segundo», of the Civil Code as worded in 1954, that \
    the child of a Spanish mother and a foreign father is Spanish only «cuando no sigan la \
    nacionalidad del padre», while the child of a Spanish father is Spanish without it, is \
    opposed to article 14 of the Constitution, under which no discrimination «por razón de \
    nacimiento, raza, sexo» may prevail, and so was repealed from 29 December 1978. If it was, \
    the fact of the father's law no longer matters."

/-- Until 18 August 1982, the child of a Spanish mother of whom it is known that they do not
follow the foreign father's nationality is Spanish, whatever the Constitution did to the
condition. -/
def apart1954 : Exception Local Answer :=
  { name := "apart-from-father"
    summary := "The child of a Spanish mother and a foreign father, of whom it is known that they \
      do not follow the father's nationality."
    basis := [law, father1954, mother1954, soil1954]
    applies := fun _ l => l.apart
    outcome := fun _ _ =>
      .determined
        { soil := .determined .conditional [soil1954]
          throughMother := .determined true [mother1954]
          throughFather := .determined true [father1954] }
        [law, father1954, mother1954, soil1954] }

/-- Until 18 August 1982, birth in Spain gives nothing to the child of foreign diplomats. A child
of a Spanish mother is not a child of foreign parents, so `apart-from-father` comes first. -/
def diplomatic1954 : Exception Local Answer :=
  { name := "diplomatic"
    summary := "A child born in Spain to foreign parents in the diplomatic service, under article \
      17 as worded in 1954."
    basis := [law, father1954, mother1954, diplomats1954, equality, repealing]
    applies := fun _ l => l.service == .diplomatic && !l.apart
    outcome := fun _ _ =>
      .determined
        { soil := .determined .none [diplomats1954]
          throughMother := .undetermined [fatherLaw, repealed]
          throughFather := .determined true [father1954] }
        [law, father1954, mother1954, diplomats1954] }

/-- From 19 August 1982 to 6 January 1991, birth in Spain gives nothing to the child of a foreign
father or mother in the diplomatic or consular service. -/
def service1982Rule : Exception Local Answer :=
  { name := "diplomatic-or-consular"
    summary := "A child born in Spain to a foreign father or mother in the diplomatic or consular \
      service, under article 17 as worded on 19 August 1982."
    basis := [law, descent1982, service1982]
    applies := fun _ l => l.service == .diplomatic || l.service == .consular
    outcome := fun _ _ =>
      .determined
        { soil := .determined .none [service1982]
          throughMother := .determined true [descent1982]
          throughFather := .determined true [descent1982] }
        [law, descent1982, service1982] }

/-- From 7 January 1991, a filiation or a birth in Spain determined after eighteen does not by
itself make the person Spanish: article 17.2 gives an option to the person instead. -/
def late1991Rule : Exception Local Answer :=
  { name := "late-determination"
    summary := "A person whose filiation, or birth in Spain, is determined after the age of \
      eighteen."
    basis := [law, late1991]
    applies := fun _ l => l.late
    outcome := fun _ _ =>
      .determined
        { soil := .determined .none [late1991]
          throughMother := .determined false [late1991]
          throughFather := .determined false [late1991] }
        [law, late1991] }

/-- From 7 January 1991, birth in Spain gives nothing to the child of a diplomatic or consular
official accredited in Spain. A person whose birth in Spain is determined after eighteen gets
nothing from it either, by `late-determination`, which comes first. -/
def service1991Rule : Exception Local Answer :=
  { name := "diplomatic-or-consular"
    summary := "A child born in Spain to a diplomatic or consular official accredited in Spain, \
      under article 17 as worded on 7 January 1991."
    basis := [law, descent1991, service1991]
    applies := fun _ l => (l.service == .diplomatic || l.service == .consular) && !l.late
    outcome := fun _ _ =>
      .determined
        { soil := .determined .none [service1991]
          throughMother := .determined true [descent1991]
          throughFather := .determined true [descent1991] }
        [law, descent1991, service1991] }

/-- From 29 December 1978, the day the Constitution came into force, to 18 August 1982: article 17
as worded in 1954. -/
def from1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1982, month := 8, day := 18 } }
    general :=
      { name := "wording-1954"
        summary := "Any child, under article 17 of the Civil Code as worded in 1954."
        basis := [law, father1954, mother1954, soil1954, equality, repealing]
        outcome := fun _ _ =>
          .determined
            { soil := .determined .conditional [soil1954]
              throughMother := .undetermined [fatherLaw, repealed]
              throughFather := .determined true [father1954] }
            [law, father1954, mother1954, soil1954] }
    exceptions := [apart1954, diplomatic1954] }

/-- From 19 August 1982 to 6 January 1991: article 17 as worded on 19 August 1982. -/
def from1982 : Rule Local Answer :=
  { inForce := { start := { year := 1982, month := 8, day := 19 },
                 stop := some { year := 1991, month := 1, day := 6 } }
    general :=
      { name := "wording-1982"
        summary := "Any child, under article 17 of the Civil Code as worded on 19 August 1982."
        basis := [law, descent1982, soil1982]
        outcome := fun _ _ =>
          .determined
            { soil := .determined .conditional [soil1982]
              throughMother := .determined true [descent1982]
              throughFather := .determined true [descent1982] }
            [law, descent1982, soil1982] }
    exceptions := [service1982Rule] }

/-- From 7 January 1991: article 17 as worded on 7 January 1991. -/
def from1991 : Rule Local Answer :=
  { inForce := { start := { year := 1991, month := 1, day := 7 } }
    general :=
      { name := "wording-1991"
        summary := "Any child, under article 17 of the Civil Code as worded on 7 January 1991."
        basis := [law, descent1991, soil1991]
        outcome := fun _ _ =>
          .determined
            { soil := .determined .conditional [soil1991]
              throughMother := .determined true [descent1991]
              throughFather := .determined true [descent1991] }
            [law, descent1991, soil1991] }
    exceptions := [late1991Rule, service1991Rule] }

/-- Spain's citizenship by birth cell. The standard child is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { service := .ordinary, late := false, apart := false }
    versions := [from1978, from1982, from1991] }

end OWL.World.ES.Cells.CivicCitizenshipByBirth
