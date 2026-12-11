import OWL.World.ES.Cells.GovOversightOmbudsman.Local

/-!
# Spain's ombudsman: the encoding

Article 54 of the Constitution names the Defensor del Pueblo, a high commissioner of the Cortes
Generales whom they designate, and leaves the institution to an organic law. From 27 May 1981 the
Organic Law on the Defensor del Pueblo sets it up. A committee of each chamber, meeting jointly,
proposes the candidate. The Congress elects by three fifths of its members, no sooner than ten
days after the proposal, and the Senate ratifies by the same majority within twenty days, for a
term of five years. Each chamber, by three fifths of its members, may remove the holder for
incapacity, notorious negligence or a final conviction for an intentional offence. From 26 March
1992 a joint committee of the two chambers makes the proposal.
-/

namespace OWL.World.ES.Cells.GovOversightOmbudsman

open OWL OWL.Topics.Gov.Oversight.Ombudsman.V1

/-- Constitution, article 54: the institution, left to an organic law. -/
def a54 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-54", version := "1978-12-29"
    language := "es"
    quote := "Una ley orgánica regulará la institución del Defensor del Pueblo, como alto \
      comisionado de las Cortes Generales, designado por éstas para la defensa de los derechos \
      comprendidos en este Título, a cuyo efecto podrá supervisar la actividad de la \
      Administración, dando cuenta a las Cortes Generales." }

/-- Organic Law on the Defensor del Pueblo, article 1, from 27 May 1981: the office. -/
def a1 : Cite :=
  { source := "ES", provision := "boe-a-1981-10325/articulo-1", version := "1981-05-27"
    language := "es"
    quote := "El Defensor del Pueblo es el alto comisionado de las Cortes Generales designado por \
      éstas para la defensa de los derechos comprendidos en el Título I de la Constitución, a \
      cuyo efecto podrá supervisar la actividad de la Administración, dando cuenta a las Cortes \
      Generales." }

/-- Article 2.1, in its wording of 27 May 1981: the term. -/
def a2term : Cite :=
  { source := "ES", provision := "boe-a-1981-10325/articulo-2", version := "1981-05-27"
    language := "es"
    quote := "El Defensor del Pueblo será elegido por las Cortes Generales para un periodo de \
      cinco años" }

/-- Article 2.2, in its wording of 27 May 1981: a committee in each chamber. -/
def a2committees : Cite :=
  { source := "ES", provision := "boe-a-1981-10325/articulo-2", version := "1981-05-27"
    language := "es"
    quote := "Tanto en el Congreso como en el Senado se designará una Comisión encargada de \
      relacionarse con el Defensor del Pueblo e informar al Pleno en cuantas ocasiones sea \
      necesario." }

/-- Article 2.3, in its wording of 27 May 1981: the two committees, meeting jointly, propose. -/
def a2propose : Cite :=
  { source := "ES", provision := "boe-a-1981-10325/articulo-2", version := "1981-05-27"
    language := "es"
    quote := "Ambas Comisiones se reunirán conjuntamente cuando así lo acuerde el Presidente del \
      Congreso, y en todo caso y bajo su presidencia, para proponer a los Plenos de las Cámaras el \
      candidato o candidatos a Defensor del Pueblo." }

/-- Article 2.4, in its wording of 27 May 1981: the Congress elects and the Senate ratifies. -/
def a2elect : Cite :=
  { source := "ES", provision := "boe-a-1981-10325/articulo-2", version := "1981-05-27"
    language := "es"
    quote := "Propuesto el candidato o candidatos, se convocará en término no inferior a diez días \
      al Pleno del Congreso para que proceda a su elección. Será designado quien obtuviese una \
      votación favorable de las tres quintas partes de los miembros del Congreso y \
      posteriormente, en un plazo máximo de veinte días, fuese ratificado por esta misma mayoría \
      del Senado." }

/-- Article 2.1, in its wording of 26 March 1992: the term, in the same words. -/
def a2term92 : Cite :=
  { source := "ES", provision := "boe-a-1981-10325/articulo-2", version := "1992-03-26"
    language := "es"
    quote := "El Defensor del Pueblo será elegido por las Cortes Generales para un periodo de \
      cinco años" }

/-- Article 2.2, in its wording of 26 March 1992: the joint committee. -/
def a2mixed92 : Cite :=
  { source := "ES", provision := "boe-a-1981-10325/articulo-2", version := "1992-03-26"
    language := "es"
    quote := "Se designará en las Cortes Generales una Comisión Mixta Congreso-Senado encargada \
      de relacionarse con el Defensor del Pueblo e informar a los respectivos Plenos en cuantas \
      ocasiones sea necesario." }

/-- Article 2.3, in its wording of 26 March 1992: the joint committee proposes. -/
def a2propose92 : Cite :=
  { source := "ES", provision := "boe-a-1981-10325/articulo-2", version := "1992-03-26"
    language := "es"
    quote := "Dicha Comisión se reunirá cuando así lo acuerden conjuntamente el Presidente del \
      Congreso y del Senado, y en todo caso, para proponer a los Plenos de las Cámaras el \
      candidato o candidatos a Defensor del Pueblo." }

/-- Article 2.4, in its wording of 26 March 1992: the election and the ratification, in the same
words. -/
def a2elect92 : Cite :=
  { source := "ES", provision := "boe-a-1981-10325/articulo-2", version := "1992-03-26"
    language := "es"
    quote := "Propuesto el candidato o candidatos, se convocará en término no inferior a diez días \
      al Pleno del Congreso para que proceda a su elección. Será designado quien obtuviese una \
      votación favorable de las tres quintas partes de los miembros del Congreso y \
      posteriormente, en un plazo máximo de veinte días, fuese ratificado por esta misma mayoría \
      del Senado." }

/-- Article 5.1, from 27 May 1981: the causes for which the chambers may remove the holder. -/
def a5causes : Cite :=
  { source := "ES", provision := "boe-a-1981-10325/articulo-5", version := "1981-05-27"
    language := "es"
    quote := "Tres) Por muerte o por incapacidad sobrevenida. Cuatro) Por actuar con notoria \
      negligencia en el cumplimiento de las obligaciones y deberes del cargo. Cinco) Por haber \
      sido condenado, mediante sentencia firme, por delito doloso." }

/-- Article 5.2, from 27 May 1981: who declares the vacancy, and the chambers' vote. -/
def a5vote : Cite :=
  { source := "ES", provision := "boe-a-1981-10325/articulo-5", version := "1981-05-27"
    language := "es"
    quote := "La vacante en el cargo se declarará por el Presidente del Congreso en los casos de \
      muerte, renuncia y expiración del plazo del mandato. En los demás casos se decidirá, por \
      mayoría de las tres quintas partes de los componentes de cada Cámara, mediante debate y \
      previa audiencia del interesado." }

/-- At least three fifths of all the members. -/
def threeFifths : VoteThreshold :=
  { share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }

/-- The Congress's plenary sits no sooner than ten days, as the text counts them, after the
proposal. -/
def tenDays : Step := .wait { count := 10, unit := .unqualifiedDay }

/-- The Congress votes by three fifths of its members. -/
def congressVote : Step := .vote .lowerChamber [threeFifths]

/-- The Senate ratifies within twenty days, as the text counts them, or the candidate is not
designated. -/
def twentyDays : Step := .deadline { count := 20, unit := .unqualifiedDay } .fails

/-- The Senate votes by three fifths of its members. -/
def senateVote : Step := .vote .upperChamber [threeFifths]

/-- Removal for a cause that article 5 states, by three fifths of the members of each chamber,
the Congress's vote listed first. -/
def removal : Outcome (List Removal) :=
  .determined [.forCause [congressVote, senateVote]] [a5causes, a5vote]

/-- The Constitution alone: article 54 leaves the institution to an organic law, not yet in
force. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1981, month := 5, day := 26 } }
    general :=
      { name := "organic-law"
        summary := "The Defensor del Pueblo, before the organic law that article 54 calls for."
        basis := [a54]
        outcome := fun _ _ =>
          .determined
            { nominate := .delegated (.body .legislature) [a54]
              appoint := .delegated (.body .legislature) [a54]
              confirm := .delegated (.body .legislature) [a54]
              term := .delegated (.body .legislature) [a54]
              remove := .delegated (.body .legislature) [a54] }
            [a54] } }

/-- The Organic Law, with a committee in each chamber. -/
def since1981 : Rule Local Answer :=
  { inForce := { start := { year := 1981, month := 5, day := 27 },
                 stop := some { year := 1992, month := 3, day := 25 } }
    general :=
      { name := "defensor-del-pueblo"
        summary := "The Defensor del Pueblo."
        basis := [a54, a1, a2term, a2committees, a2propose, a2elect, a5causes, a5vote]
        outcome := fun _ _ =>
          .determined
            { nominate :=
                .determined (.only [.actor (.other "Comisiones del Congreso y del Senado")])
                  [a2committees, a2propose]
              appoint := .determined [tenDays, congressVote] [a2elect]
              confirm := .determined [twentyDays, senateVote] [a2elect]
              term := .determined { term := some { count := 5, unit := .year } } [a2term]
              remove := removal }
            [a54, a1, a2term, a2committees, a2propose, a2elect, a5causes, a5vote] } }

/-- The Organic Law, with the joint committee. -/
def since1992 : Rule Local Answer :=
  { inForce := { start := { year := 1992, month := 3, day := 26 } }
    general :=
      { name := "defensor-del-pueblo"
        summary := "The Defensor del Pueblo."
        basis := [a54, a1, a2term92, a2mixed92, a2propose92, a2elect92, a5causes, a5vote]
        outcome := fun _ _ =>
          .determined
            { nominate :=
                .determined (.only [.actor (.other "Comisión Mixta Congreso-Senado")])
                  [a2mixed92, a2propose92]
              appoint := .determined [tenDays, congressVote] [a2elect92]
              confirm := .determined [twentyDays, senateVote] [a2elect92]
              term := .determined { term := some { count := 5, unit := .year } } [a2term92]
              remove := removal }
            [a54, a1, a2term92, a2mixed92, a2propose92, a2elect92, a5causes, a5vote] } }

/-- Spain's ombudsman cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978, since1981, since1992] }

end OWL.World.ES.Cells.GovOversightOmbudsman
