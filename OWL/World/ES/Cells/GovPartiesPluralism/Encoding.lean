import OWL.World.ES.Cells.GovPartiesPluralism.Local

/-!
# Spain's party pluralism: the encoding

Article 6 of the Constitution makes the creation of parties and their activity free within
respect for the Constitution and the law, so the headline is that several parties are allowed.
Until 5 June 1981 the articles of the Law 45/1959 on Public Order then in force, which the text
mirror does not hold, governed emergency law, so the whole answer is a gap.

From 6 June 1981 to 28 June 2002 the Law 54/1978 on Political Parties narrows the headline. A
party gains legal personality by depositing a notarial act in the Registry, and only a judge
dissolves it, on the two grounds of article 5.2: an unlawful association under the Penal Code,
and an organisation or activity contrary to democratic principles. Parties are created in the
exercise of the right of association, whose secret and paramilitary forms article 22 of the
Constitution bans. From 24 May 1996 article 515 of the Penal Code of 1995 lists the unlawful
associations.

From 29 June 2002 the Organic Law 6/2002 on Political Parties narrows the headline. A party
needs promoters who meet article 2.1 and a founding act in a public document, and it gains legal
personality when entered in the Registry. No party may continue or succeed one declared illegal
and dissolved, and a party may be dissolved as an illicit association under article 515 of the
Penal Code. A judge dissolves a party on the grounds of article 10.2. From 1 April 2015 a court
may also declare a party extinct under article 12 bis, and the Registry enters that with the
dissolutions.

No text names a leading party, a front every party must join, or an ideology every party must
hold, and emergency law does not suspend parties. The effective answer is that several parties
are allowed.
-/

namespace OWL.World.ES.Cells.GovPartiesPluralism

open OWL OWL.Topics.Gov.Parties.Pluralism.V1

/-- Constitution, article 6: parties are free within respect for the Constitution and the law. -/
def c6 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-6", version := "1978-12-29"
    language := "es"
    quote := "Los partidos políticos expresan el pluralismo político, concurren a la formación y \
      manifestación de la voluntad popular y son instrumento fundamental para la participación \
      política. Su creación y el ejercicio de su actividad son libres dentro del respeto a la \
      Constitución y a la ley." }

/-- Constitution, article 22.2: associations with criminal ends or means are illegal. -/
def c22crime : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-22", version := "1978-12-29"
    language := "es"
    quote := "Las asociaciones que persigan fines o utilicen medios tipificados como delito son \
      ilegales." }

/-- Constitution, article 22.5: secret and paramilitary associations are banned. -/
def c22secret : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-22", version := "1978-12-29"
    language := "es"
    quote := "Se prohíben las asociaciones secretas y las de carácter paramilitar." }

/-- Law 54/1978, article 1: Spaniards may create parties freely, in the exercise of the right of
association. -/
def l1 : Cite :=
  { source := "ES", provision := "boe-a-1978-29843/articulo-1", version := "1978-12-09"
    language := "es"
    quote := "Los españoles podrán crear libremente partidos políticos en el ejercicio de su \
      derecho fundamental de asociación." }

/-- Law 54/1978, article 2.1: legal personality by deposit in the Registry. -/
def l2 : Cite :=
  { source := "ES", provision := "boe-a-1978-29843/articulo-2", version := "1978-12-09"
    language := "es"
    quote := "Los partidos políticos adquirirán personalidad jurídica el vigésimo primer día \
      siguiente a aquel en que los dirigentes o promotores depositen, en el Registro que a estos \
      efectos existirá en el Ministerio del Interior, acta notarial suscrita por los mismos" }

/-- Law 54/1978, article 3.1: signs of criminal unlawfulness go to the prosecutor. -/
def l3 : Cite :=
  { source := "ES", provision := "boe-a-1978-29843/articulo-3", version := "1978-12-09"
    language := "es"
    quote := "Si del examen de la documentación presentada se dedujesen indicios racionales de \
      ilicitud penal del partido, el Ministerio del Interior lo pondrá en conocimiento del \
      Ministerio Fiscal en el plazo de quince días" }

/-- Law 54/1978, article 5.1: only a judge suspends or dissolves a party. -/
def l5 : Cite :=
  { source := "ES", provision := "boe-a-1978-29843/articulo-5", version := "1978-12-09"
    language := "es"
    quote := "La suspensión y disolución de los partidos políticos sólo podrá acordarse por \
      decisión de la autoridad judicial competente." }

/-- Law 54/1978, article 5.2: the only grounds of dissolution. -/
def l5grounds : Cite :=
  { source := "ES", provision := "boe-a-1978-29843/articulo-5", version := "1978-12-09"
    language := "es"
    quote := "La disolución de los partidos sólo podrá declararse en los siguientes casos:" }

/-- Law 54/1978, article 5.2 a): an unlawful association under the Penal Code. -/
def l5illicit : Cite :=
  { source := "ES", provision := "boe-a-1978-29843/articulo-5", version := "1978-12-09"
    language := "es"
    quote := "Cuando incurran en supuestos tipificados como asociación ilícita en el Código \
      Penal." }

/-- Law 54/1978, article 5.2 b): an organisation or activity contrary to democratic
principles. -/
def l5democratic : Cite :=
  { source := "ES", provision := "boe-a-1978-29843/articulo-5", version := "1978-12-09"
    language := "es"
    quote := "Cuando su organización o actividades sean contrarias a los principios democráticos." }

/-- Organic Law 6/2002, article 1.1, as made in 2002: Spaniards may create parties freely. -/
def free2002 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-1", version := "2002-06-29"
    language := "es"
    quote := "Los españoles podrán crear libremente partidos políticos conforme a lo dispuesto en \
      la Constitución y en la presente Ley Orgánica." }

/-- Organic Law 6/2002, article 1.1, as worded from 1 April 2015: citizens of the European Union
may create parties freely. -/
def free2015 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-1", version := "2015-04-01"
    language := "es"
    quote := "Los ciudadanos de la Unión Europea podrán crear libremente partidos políticos \
      conforme a lo dispuesto en la Constitución y en la presente ley orgánica." }

/-- Organic Law 6/2002, article 2.1: who may promote a party. -/
def promoters : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-2", version := "2002-06-29"
    language := "es"
    quote := "Los promotores de un partido político deben ser personas físicas, mayores de edad, \
      que se encuentren en el pleno ejercicio de sus derechos, no estén sujetos a ninguna \
      condición legal para el ejercicio de los mismos y no hayan sido penalmente condenados por \
      asociación ilícita, o por alguno de los delitos graves previstos en los Títulos XXI a XXIV \
      del Código Penal." }

/-- Organic Law 6/2002, article 3.1, as made in 2002: the founding act. -/
def act2002 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-3", version := "2002-06-29"
    language := "es"
    quote := "El acuerdo de constitución habrá de formalizarse mediante acta fundacional, que \
      deberá constar en documento público y contener, en todo caso, la identificación personal \
      de los promotores, la denominación del partido que se propone constituir, los integrantes \
      de los órganos directivos provisionales, el domicilio y los estatutos por los que habrá de \
      regirse el partido que trata de constituirse." }

/-- Organic Law 6/2002, article 3.1, as worded from 1 April 2015: the founding act. -/
def act2015 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-3", version := "2015-04-01"
    language := "es"
    quote := "El acuerdo de constitución habrá de formalizarse mediante acta fundacional, que \
      deberá constar en documento público y contener, en todo caso, la identificación personal \
      de los promotores, la denominación del partido que se propone constituir, los integrantes \
      de los órganos directivos provisionales, el domicilio y los estatutos por los que habrá de \
      regirse el partido que trata de constituirse." }

/-- Organic Law 6/2002, article 3.2, as made in 2002: legal personality by registration. -/
def registry2002 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-3", version := "2002-06-29"
    language := "es"
    quote := "Los partidos políticos adquieren personalidad jurídica por la inscripción en el \
      Registro de Partidos Políticos que, a estos efectos, existirá en el Ministerio del \
      Interior, previa presentación en aquél del acta fundacional suscrita por sus promotores, \
      acompañada de aquellos documentos que acrediten el cumplimiento de los requisitos previstos \
      en la presente Ley Orgánica." }

/-- Organic Law 6/2002, article 3.2, as worded from 1 April 2015: what the statutes must hold. -/
def statutes2015 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-3", version := "2015-04-01"
    language := "es"
    quote := "Los estatutos de los partidos políticos tendrán, al menos, el siguiente contenido:" }

/-- Organic Law 6/2002, article 3.4, as worded from 1 April 2015: legal personality by
registration. -/
def registry2015 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-3", version := "2015-04-01"
    language := "es"
    quote := "Los partidos políticos adquieren personalidad jurídica por la inscripción en el \
      Registro de Partidos Políticos que, a estos efectos, existirá en el Ministerio del \
      Interior, previa presentación en aquel del acta fundacional suscrita por sus promotores, \
      acompañada de aquellos documentos que acrediten el cumplimiento de los requisitos previstos \
      en la presente ley Orgánica." }

/-- Organic Law 6/2002, article 4.4, as worded from 1 April 2015: the Registry enters an
extinction with the dissolutions. -/
def entry2015 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-4", version := "2015-04-01"
    language := "es"
    quote := "La inscripción en el Registro producirá efectos indefinidamente mientras no se \
      anote en el mismo su suspensión o disolución, por notificación de la decisión acordada por \
      el propio partido de acuerdo con las previsiones estatutarias, por ser declarado \
      judicialmente ilegal y disuelto o suspendido o por ser declarado judicialmente extinguido \
      de acuerdo con lo previsto en el artículo 12 bis." }

/-- Organic Law 6/2002, article 9.2, as made in 2002: when a party is declared illegal. -/
def illegal2002 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-9", version := "2002-06-29"
    language := "es"
    quote := "Un partido político será declarado ilegal cuando su actividad vulnere los \
      principios democráticos, particularmente cuando con la misma persiga deteriorar o destruir \
      el régimen de libertades o imposibilitar o eliminar el sistema democrático, mediante alguna \
      de las siguientes conductas, realizadas de forma reiterada y grave:" }

/-- Organic Law 6/2002, article 9.2, as worded from 1 April 2015: when a party is declared
illegal. -/
def illegal2015 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-9", version := "2015-04-01"
    language := "es"
    quote := "Un partido político será declarado ilegal cuando su actividad vulnere los \
      principios democráticos, particularmente cuando con la misma persiga deteriorar o destruir \
      el régimen de libertades o imposibilitar o eliminar el sistema democrático, mediante alguna \
      de las siguientes conductas, realizadas de forma reiterada y grave:" }

/-- Organic Law 6/2002, article 10.1, as made in 2002: dissolution by the members or a judge. -/
def dissolution2002 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-10", version := "2002-06-29"
    language := "es"
    quote := "Además de por decisión de sus miembros, acordada por las causas y por los \
      procedimientos previstos en sus estatutos, sólo procederá la disolución de un partido \
      político o, en su caso, su suspensión, por decisión de la autoridad judicial competente y \
      en los términos previstos en los apartados 2 y 3 del presente artículo." }

/-- Organic Law 6/2002, article 10.1, as worded from 1 April 2015: dissolution by the members or
a judge. -/
def dissolution2015 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-10", version := "2015-04-01"
    language := "es"
    quote := "Además de por decisión de sus miembros, acordada por las causas y por los \
      procedimientos previstos en sus estatutos, procederá la disolución de un partido político \
      o, en su caso, su suspensión, por decisión de la autoridad judicial competente y en los \
      términos previstos en los apartados 2 y 3." }

/-- Organic Law 6/2002, article 10.2, as made in 2002: the grounds of judicial dissolution. -/
def grounds2002 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-10", version := "2002-06-29"
    language := "es"
    quote := "La disolución judicial de un partido político será acordada por el órgano \
      jurisdiccional competente en los casos siguientes:" }

/-- Organic Law 6/2002, article 10.2, as worded from 1 April 2015: the grounds of judicial
dissolution. -/
def grounds2015 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-10", version := "2015-04-01"
    language := "es"
    quote := "La disolución judicial de un partido político será acordada por el órgano \
      jurisdiccional competente en los casos siguientes:" }

/-- Organic Law 6/2002, article 10.2 a), as made in 2002: an illicit association under the Penal
Code. -/
def illicit2002 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-10", version := "2002-06-29"
    language := "es"
    quote := "Cuando incurra en supuestos tipificados como asociación ilícita en el Código Penal." }

/-- Organic Law 6/2002, article 10.2 a), as worded from 1 April 2015: an illicit association
under the Penal Code. -/
def illicit2015 : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-10", version := "2015-04-01"
    language := "es"
    quote := "Cuando incurra en supuestos tipificados como asociación ilícita en el Código Penal." }

/-- Organic Law 6/2002, article 12.1 b): no party may continue or succeed a dissolved one. -/
def successor : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-12", version := "2002-06-29"
    language := "es"
    quote := "Se presumirá fraudulenta y no procederá la creación de un nuevo partido político o \
      la utilización de otro ya inscrito en el Registro que continúe o suceda la actividad de un \
      partido declarado ilegal y disuelto." }

/-- Organic Law 6/2002, article 12 bis.1, from 1 April 2015: the judicial declaration of
extinction. -/
def extinction : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-12-bis", version := "2015-04-01"
    language := "es"
    quote := "El órgano competente, a iniciativa del Registro de Partidos Políticos, de oficio o \
      a instancia de los interesados solicitará a la Jurisdicción contencioso-administrativa, la \
      declaración judicial de extinción de un partido político que se encuentre en alguna de las \
      siguientes situaciones:" }

/-- Penal Code, article 515, as worded from 24 May 1996: the illicit associations. -/
def penal1996 : Cite :=
  { source := "ES", provision := "boe-a-1995-25444/articulo-515", version := "1996-05-24"
    language := "es"
    quote := "Son punibles las asociaciones ilícitas, teniendo tal consideración:" }

/-- Penal Code, article 515, as worded from 1 February 2000: the illicit associations. -/
def penal2000 : Cite :=
  { source := "ES", provision := "boe-a-1995-25444/articulo-515", version := "2000-02-01"
    language := "es"
    quote := "Son punibles las asociaciones ilícitas, teniendo tal consideración:" }

/-- Penal Code, article 515, as worded from 23 December 2010: the illicit associations. -/
def penal2010 : Cite :=
  { source := "ES", provision := "boe-a-1995-25444/articulo-515", version := "2010-12-23"
    language := "es"
    quote := "Son punibles las asociaciones ilícitas, teniendo tal consideración:" }

/-- The public order law's articles in force before 6 June 1981, which the text mirror does not
hold. -/
def publicOrder : Blocker :=
  .gap "before 6 June 1981, the Law 45/1959 of 30 July on Public Order, whose articles 25 to 51 \
    the repealing provision of the Organic Law 4/1981 repeals from that day, so far as it was in \
    force, which the text mirror does not hold"

/-- Where the law was searched for an ideology or loyalty every party must follow, and for
what. -/
abbrev ideologySearches : List String :=
  ["text mirror, ES at b09dbad, boe-a-1978-31229 and boe-a-2002-12756, every provision and \
    wording, and the other 27 norms, every provision and wording that has partido: ideolog, \
    lealtad, fidelidad, acatamiento, principios, valores"]

/-- Where the law was searched for a party named as leading, or a front every party must join,
and for what. -/
abbrev partySearches : List String :=
  ["text mirror, ES at b09dbad, the 29 norms, every provision and wording: partido",
   "text mirror, ES at b09dbad, the 29 norms, every provision and wording that has partido: \
    frente, coalici, federaci, único, dirig"]

/-- Where the law was searched for the suspension of parties under emergency law, and for
what. -/
abbrev emergencySearches : List String :=
  ["text mirror, ES at b09dbad, boe-a-1978-31229 articles 55 and 116, and boe-a-1981-12774, \
    every provision and wording: partido, asociaci, suspen"]

/-- Where the law was searched, at the commit that holds the Law 54/1978, for an ideology or
loyalty every party must follow, and for what. -/
abbrev ideologySearches1981 : List String :=
  ["text mirror, ES at 73bd99d, the 51 norms, every provision and wording that has partido: \
    ideolog, lealtad, fidelidad, acatamiento, principios, valores"]

/-- Where the law was searched, at the commit that holds the Law 54/1978, for a party named as
leading, or a front every party must join, and for what. -/
abbrev partySearches1981 : List String :=
  ["text mirror, ES at 73bd99d, the 51 norms, every provision and wording: partido",
   "text mirror, ES at 73bd99d, the 51 norms, every provision and wording that has partido: \
    frente, coalici, federaci, único, dirig"]

/-- Where the law was searched, at the commit that holds the Law 54/1978, for the suspension of
parties under emergency law, and for what. -/
abbrev emergencySearches1981 : List String :=
  ["text mirror, ES at 73bd99d, boe-a-1978-31229 articles 55 and 116, and boe-a-1981-12774, \
    every provision and wording: partido, asociaci, suspen"]

/-- Every kind on the checklist under the Law 54/1978, before the Penal Code of 1995. -/
def conditions1981 : Kind → Accounted
  | .requiredIdeology => .searched ideologySearches1981
  | .leadingParty => .searched partySearches1981
  | .bannedKinds => .found .narrows [l1, c22crime, c22secret, l5illicit]
  | .compulsoryFront => .searched partySearches1981
  | .registrationThreshold => .found .narrows [l2, l3]
  | .dissolutionGrounds => .found .narrows [l5, l5grounds, l5illicit, l5democratic]
  | .emergencySuspension => .searched emergencySearches1981

/-- Every kind on the checklist under the Law 54/1978, with the Penal Code of 1995. -/
def conditions1996 : Kind → Accounted
  | .requiredIdeology => .searched ideologySearches1981
  | .leadingParty => .searched partySearches1981
  | .bannedKinds => .found .narrows [l1, c22crime, c22secret, l5illicit, penal1996]
  | .compulsoryFront => .searched partySearches1981
  | .registrationThreshold => .found .narrows [l2, l3]
  | .dissolutionGrounds => .found .narrows [l5, l5grounds, l5illicit, l5democratic]
  | .emergencySuspension => .searched emergencySearches1981

/-- Every kind on the checklist under the Organic Law 6/2002 as made in 2002. -/
def conditions2002 : Kind → Accounted
  | .requiredIdeology => .searched ideologySearches
  | .leadingParty => .searched partySearches
  | .bannedKinds => .found .narrows [successor, illicit2002, penal2000]
  | .compulsoryFront => .searched partySearches
  | .registrationThreshold => .found .narrows [act2002, registry2002, promoters]
  | .dissolutionGrounds => .found .narrows [dissolution2002, grounds2002, illegal2002]
  | .emergencySuspension => .searched emergencySearches

/-- Every kind on the checklist under the Organic Law 6/2002 as worded from 1 April 2015. -/
def conditions2015 : Kind → Accounted
  | .requiredIdeology => .searched ideologySearches
  | .leadingParty => .searched partySearches
  | .bannedKinds => .found .narrows [successor, illicit2015, penal2010]
  | .compulsoryFront => .searched partySearches
  | .registrationThreshold => .found .narrows [act2015, statutes2015, registry2015, promoters]
  | .dissolutionGrounds =>
    .found .narrows [dissolution2015, grounds2015, illegal2015, extinction, entry2015]
  | .emergencySuspension => .searched emergencySearches

/-- Before the Organic Law 4/1981: the public order law then in force is not in the mirror. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1981, month := 6, day := 5 } }
    general :=
      { name := "partidos"
        summary := "Any party, before the Organic Law 4/1981 on the states of alarm, exception \
          and siege."
        basis := [c6]
        outcome := fun _ _ => .undetermined [publicOrder] } }

/-- The Law 54/1978, from the Organic Law 4/1981, before the Penal Code of 1995. -/
def since1981 : Rule Local Answer :=
  { inForce := { start := { year := 1981, month := 6, day := 6 },
                 stop := some { year := 1996, month := 5, day := 23 } }
    general :=
      { name := "partidos"
        summary := "Any party, under the Law 54/1978, before the Penal Code of 1995."
        basis := [c6, l1, l2, l3, l5, l5grounds, l5illicit, l5democratic, c22crime, c22secret]
        outcome := fun _ _ =>
          .determined
            { headline := .determined .several [c6]
              conditions := conditions1981
              effective :=
                .determined .several
                  [c6, l1, l2, l3, l5, l5grounds, l5illicit, l5democratic, c22crime,
                    c22secret] }
            [c6, l1, l2, l3, l5, l5grounds, l5illicit, l5democratic, c22crime, c22secret] } }

/-- The Law 54/1978, with the Penal Code of 1995, before the Organic Law 6/2002. -/
def since1996 : Rule Local Answer :=
  { inForce := { start := { year := 1996, month := 5, day := 24 },
                 stop := some { year := 2002, month := 6, day := 28 } }
    general :=
      { name := "partidos"
        summary := "Any party, under the Law 54/1978 and the Penal Code of 1995."
        basis := [c6, l1, l2, l3, l5, l5grounds, l5illicit, l5democratic, c22crime, c22secret,
          penal1996]
        outcome := fun _ _ =>
          .determined
            { headline := .determined .several [c6]
              conditions := conditions1996
              effective :=
                .determined .several
                  [c6, l1, l2, l3, l5, l5grounds, l5illicit, l5democratic, c22crime, c22secret,
                    penal1996] }
            [c6, l1, l2, l3, l5, l5grounds, l5illicit, l5democratic, c22crime, c22secret,
              penal1996] } }

/-- The Organic Law 6/2002, as made in 2002. -/
def since2002 : Rule Local Answer :=
  { inForce := { start := { year := 2002, month := 6, day := 29 },
                 stop := some { year := 2015, month := 3, day := 31 } }
    general :=
      { name := "partidos"
        summary := "Any party, under the Organic Law 6/2002 as made in 2002."
        basis := [c6, free2002, promoters, act2002, registry2002, illegal2002, dissolution2002,
          grounds2002, illicit2002, successor, penal2000]
        outcome := fun _ _ =>
          .determined
            { headline := .determined .several [c6]
              conditions := conditions2002
              effective :=
                .determined .several
                  [c6, free2002, promoters, act2002, registry2002, illegal2002, dissolution2002,
                    grounds2002, illicit2002, successor, penal2000] }
            [c6, free2002, promoters, act2002, registry2002, illegal2002, dissolution2002,
              grounds2002, illicit2002, successor, penal2000] } }

/-- The Organic Law 6/2002, as worded from 1 April 2015, with the judicial extinction of article
12 bis. -/
def since2015 : Rule Local Answer :=
  { inForce := { start := { year := 2015, month := 4, day := 1 } }
    general :=
      { name := "partidos"
        summary := "Any party, under the Organic Law 6/2002 as worded from 1 April 2015."
        basis := [c6, free2015, promoters, act2015, statutes2015, registry2015, entry2015,
          illegal2015, dissolution2015, grounds2015, illicit2015, successor, extinction,
          penal2010]
        outcome := fun _ _ =>
          .determined
            { headline := .determined .several [c6]
              conditions := conditions2015
              effective :=
                .determined .several
                  [c6, free2015, promoters, act2015, statutes2015, registry2015, entry2015,
                    illegal2015, dissolution2015, grounds2015, illicit2015, successor,
                    extinction, penal2010] }
            [c6, free2015, promoters, act2015, statutes2015, registry2015, entry2015, illegal2015,
              dissolution2015, grounds2015, illicit2015, successor, extinction, penal2010] } }

/-- Spain's party pluralism cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978, since1981, since1996, since2002, since2015] }

end OWL.World.ES.Cells.GovPartiesPluralism
