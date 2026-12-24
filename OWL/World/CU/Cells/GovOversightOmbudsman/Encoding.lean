import OWL.World.CU.Cells.GovOversightOmbudsman.Local

/-!
# Cuba's ombudsman: the encoding

No law that the text mirror holds sets up an ombudsman for the State's administration. Article 61 of
the Constitution of 2019 has the authorities themselves deal with complaints, by the procedure that
the law sets. From 13 March 2025 that law is Ley 167/2023: a unit inside each body, under the body's
own head, deals with them. Two organs of the State also take complaints, and neither is an office
of this kind. The Fiscalía, the prosecution service, decides by resolutions that bind (Ley
160/2022, and Ley 83 of 1997 before it), and the Contraloría, the comptroller, investigates those
that concern its own mission, the control of public funds and of how they are managed (Ley 158/2022,
and Ley 107 of 2009 before it). So the answer is "no rule" from that day, resting on the searches.

Before it, from 10 April 2019 to 12 March 2025, neither organ is such an office either, but the
earlier rules on complaints, which could have set one up, are not in the mirror, and no text read
names them. The answer for those days is a gap for those rules.
-/

namespace OWL.World.CU.Cells.GovOversightOmbudsman

open OWL OWL.Topics.Gov.Oversight.Ombudsman.V1

/-- Constitution, article 61: the right to address complaints and petitions to the authorities,
which must deal with them by the procedure that the law sets. -/
def a61 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-61", version := "2019-04-10"
    language := "es"
    quote := "Las personas tienen derecho a dirigir quejas y peticiones a las autoridades, las que \
      están obligadas a tramitarlas y dar las respuestas oportunas, pertinentes y fundamentadas en \
      el plazo y según el procedimiento establecido en la ley." }

/-- Constitution, article 156, first paragraph: the mission of the Fiscalía, the prosecution
service. -/
def a156 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-156", version := "2019-04-10"
    language := "es"
    quote := "La Fiscalía General de la República es el órgano del Estado que tiene como misión \
      fundamental ejercer el control de la investigación penal y el ejercicio de la acción penal \
      pública en representación del Estado, así como velar por el estricto cumplimiento de la \
      Constitución, las leyes y demás disposiciones legales por los órganos del Estado, las \
      entidades y por los ciudadanos." }

/-- Constitution, article 160, first paragraph: the mission of the Contraloría, the comptroller. -/
def a160 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-160", version := "2019-04-10"
    language := "es"
    quote := "La Contraloría General de la República es el órgano del Estado que tiene como misión \
      fundamental velar por la correcta y transparente administración de los fondos públicos y el \
      control superior sobre la gestión administrativa." }

/-- Ley 83/1997, on the Fiscalía, article 20, as the correction of errors of 16 February 1998 has
it: the prosecutor's resolution orders that legality be restored. -/
def p20 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-83/articulo-20", version := "1998-02-16"
    language := "es"
    quote := "—Resolución.—Cuando en la misma se disponga que se restablezca la legalidad \
      quebrantada." }

/-- Ley 83/1997, article 21.1: the prosecutor's resolution binds. -/
def p21 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-83/articulo-21", version := "1998-01-01"
    language := "es"
    quote := "La resolución que emite el Fiscal para que se restablezca la legalidad no puede \
      interferir en la esfera de atribuciones exclusivas de los órganos y organismos del Estado, \
      siendo de obligatorio cumplimiento, por parte del órgano, autoridad o funcionario al cual se \
      dirige" }

/-- Ley 83/1997, article 24.1, as the correction of errors has it: the Fiscalía deals with the
complaints of citizens. -/
def p24 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-83/articulo-24", version := "1998-02-16"
    language := "es"
    quote := "La Fiscalía General de la República a través del Fiscal designado, atiende, \
      investiga y responde en el plazo de sesenta días, las denuncias, quejas y reclamaciones que \
      en el orden legal formulen los ciudadanos." }

/-- Ley 83/1997, article 24.2: a complaint that is borne out ends in such a resolution. -/
def p24order : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-83/articulo-24", version := "1998-02-16"
    language := "es"
    quote := "Si en las investigaciones a que se refiere el párrafo anterior se aprecia que han \
      sido violados los derechos de algún ciudadano, el Fiscal actuante dispondrá mediante \
      resolución que se restablezca la legalidad." }

/-- The regulation of Ley 83/1997, article 47: the prosecutor who finds a violation issues the
resolution of article 21 of the law. -/
def r47 : Cite :=
  { source := "CU", provision := "go-1998-o63-acuerdo-p1045/articulo-47", version := "1998-12-18"
    language := "es"
    quote := "El Fiscal, cuando comprueba la existencia de violaciones emite una Resolución \
      conforme a lo establecido en el Artículo 21 de la Ley de la Fiscalía General de la \
      República." }

/-- Ley 107/2009, on the Contraloría, article 1.3: its mission is to help the National Assembly and
the Consejo de Estado in the highest control of the organs of the State. -/
def k1 : Cite :=
  { source := "CU", provision := "go-2009-ex29-ley-107/articulo-1", version := "2009-08-01"
    language := "es"
    quote := "El objetivo y misión fundamental de la Contraloría General de la República es \
      auxiliar a la Asamblea Nacional del Poder Popular y al Consejo de Estado, en la ejecución de \
      la más alta fiscalización sobre los órganos del Estado y del Gobierno" }

/-- Ley 107/2009, article 31 f): the Contraloría investigates the complaints about the State's
resources and corruption. -/
def k31 : Cite :=
  { source := "CU", provision := "go-2009-ex29-ley-107/articulo-31", version := "2009-08-01"
    language := "es"
    quote := "f) evaluar, atender, investigar y responder las quejas y denuncias de la población \
      que reciba vinculadas con el descontrol y mala utilización de los recursos del Estado, así \
      como de posibles actos de corrupción administrativa;" }

/-- Ley 160/2022, on the Fiscalía, article 12 g): it deals with complaints of violated rights. -/
def f12 : Cite :=
  { source := "CU", provision := "goc-2023-56-o5/articulo-12", version := "2023-05-10"
    language := "es"
    quote := "g) atender, tramitar y responder las quejas, peticiones y denuncias de las personas \
      naturales y jurídicas sobre presuntos derechos vulnerados;" }

/-- Ley 160/2022, article 48.1 a): the prosecutor's resolution orders that legality be restored. -/
def f48 : Cite :=
  { source := "CU", provision := "goc-2023-56-o5/articulo-48", version := "2023-05-10"
    language := "es"
    quote := "a) Resolución: cuando se disponga que se restablezca la legalidad quebrantada;" }

/-- Ley 160/2022, article 49: the prosecutor's resolution binds. -/
def f49 : Cite :=
  { source := "CU", provision := "goc-2023-56-o5/articulo-49", version := "2023-05-10"
    language := "es"
    quote := "La resolución del fiscal es de obligatorio cumplimiento y se ejecuta en el plazo de \
      veinte días naturales a partir de la fecha de su notificación." }

/-- Ley 158/2022, on the Contraloría, article 3.1: its mission, in the words of the Constitution. -/
def c3 : Cite :=
  { source := "CU", provision := "goc-2023-181-o21/articulo-3", version := "2023-05-30"
    language := "es"
    quote := "La Contraloría General de la República es el órgano del Estado que tiene como misión \
      fundamental velar por la correcta y transparente administración de los fondos públicos y el \
      control superior sobre la gestión administrativa." }

/-- Ley 158/2022, article 102.2: the Contraloría investigates the complaints that concern its
mission. -/
def c102 : Cite :=
  { source := "CU", provision := "goc-2023-181-o21/articulo-102", version := "2023-05-30"
    language := "es"
    quote := "La Contraloría General de la República atiende, gestiona y tramita las quejas y \
      peticiones de las personas; investiga y responde o supervisa, según corresponda, las \
      relacionadas con su misión." }

/-- Ley 167/2023, on complaints and petitions, article 1.1: it regulates the system that deals with
them. -/
def q1 : Cite :=
  { source := "CU", provision := "goc-2024-685-o123/articulo-1", version := "2025-03-13"
    language := "es"
    quote := "La presente Ley tiene por objeto regular la estructura y funcionamiento del sistema \
      de atención a las quejas y peticiones de las personas a las autoridades, directivos, \
      funcionarios y empleados del Estado." }

/-- Ley 167/2023, article 9.2: the system is made of the unit at the seat of the President and the
Government and of the units that each authority creates in its own body. -/
def q9 : Cite :=
  { source := "CU", provision := "goc-2024-685-o123/articulo-9", version := "2025-03-13"
    language := "es"
    quote := "Forman parte del Sistema, la estructura designada para la atención de las quejas y \
      peticiones radicada en la sede del Presidente y el Gobierno de la República y las demás \
      unidades organizativas que a esos efectos se creen por las autoridades competentes, en sus \
      respectivas entidades." }

/-- Ley 167/2023, article 9.4: each unit is under the highest authority of its own body. -/
def q9under : Cite :=
  { source := "CU", provision := "goc-2024-685-o123/articulo-9", version := "2025-03-13"
    language := "es"
    quote := "Se entiende como unidad organizativa a la estructura encargada de cumplir las \
      funciones establecidas en el Artículo 19 de esta Ley en cada institución, las que se \
      subordinan a su máxima autoridad y se adecuan a sus particularidades." }

/-- Ley 167/2023, article 12: the National Assembly, the Fiscalía, the Supreme Court, the
Contraloría and the electoral council each set their own way of dealing with complaints. -/
def q12 : Cite :=
  { source := "CU", provision := "goc-2024-685-o123/articulo-12", version := "2025-03-13"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular, la Fiscalía General de la República, el \
      Tribunal Supremo Popular, la Contraloría General de la República y el Consejo Electoral \
      Nacional definen sus sistemas de trabajo para la atención a las quejas y peticiones" }

/-- Ley 167/2023, article 44: what the unit at the seat of the President and the Government does for
the others is to guide their method and to coordinate. -/
def q44 : Cite :=
  { source := "CU", provision := "goc-2024-685-o123/articulo-44", version := "2025-03-13"
    language := "es"
    quote := "La estructura designada para la atención de las quejas y peticiones radicada en la \
      sede del Presidente y el Gobierno de la República, atiende metodológicamente la actividad de \
      los organismos de la Administración Central del Estado, las entidades nacionales, los \
      gobiernos provinciales y las administraciones locales; establece relaciones de coordinación \
      y cooperación con el resto de las unidades organizativas creadas a esos efectos en los demás \
      órganos del Estado." }

/-- Where an ombudsman, or an office like one, was searched for, and for what. -/
abbrev searches : List String :=
  ["text mirror, CU at 2ec1fe8, all 58 norms, every provision: ombudsman, defensor, comisionad, \
    procurador, personero, veedor",
   "text mirror, CU at 2ec1fe8, all 58 norms, every provision: queja, planteamiento, petición de \
    las personas, petición de la población, reclamación de los ciudadanos, reclamación de la \
    población, atención a la población, derechos ciudadanos",
   "text mirror, CU at 2ec1fe8, goc-2024-685-o123, goc-2023-56-o5, go-1997-ex8-ley-83, \
    go-1998-o63-acuerdo-p1045 and go-2009-ex29-ley-107, every provision, read in full for an \
    office that receives complaints about the administration",
   "text mirror, CU at 2ec1fe8, the titles of the norms in the manifest: queja, defensor",
   "www.gacetaoficial.gob.cu, the site's keyword pages as a web archive holds them, addresses \
    with: queja, defensor, poblacion, peticion"]

/-- The rules on complaints in force until 12 March 2025, which no text read names and the text
mirror does not hold. -/
def complaints : Blocker :=
  .gap "the rules on how the authorities deal with complaints and petitions, which article 61 of \
    the Constitution leaves to the law, for each day from 10 April 2019 to 12 March 2025, before \
    the Ley 167/2023 came into force: its transitional provision keeps them for the matters then \
    pending, no text read names them, and the text mirror does not hold them"

/-- Until 9 May 2023: under the earlier laws on the Fiscalía and on the Contraloría, the rules on
complaints are missing. -/
def underLey83 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2023, month := 5, day := 9 } }
    general :=
      { name := "complaints-rules-missing-before-ley-160"
        summary := "The State's administration, under the earlier laws on the Fiscalía and the \
          Contraloría."
        basis := [a61, a156, a160, p20, p21, p24, p24order, r47, k1, k31]
        searched := searches
        outcome := fun _ _ => .undetermined [complaints] } }

/-- From 10 to 29 May 2023: the new law on the Fiscalía is in force, and the new one on the
Contraloría is not yet. The rules on complaints are missing. -/
def underLey160 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2023, month := 5, day := 10 }
        stop := some { year := 2023, month := 5, day := 29 } }
    general :=
      { name := "complaints-rules-missing-before-ley-158"
        summary := "The State's administration, from the law on the Fiscalía of 2022 until the law \
          on the Contraloría of 2022."
        basis := [a61, a156, a160, f12, f48, f49, k1, k31]
        searched := searches
        outcome := fun _ _ => .undetermined [complaints] } }

/-- From 30 May 2023 to 12 March 2025: under the new laws on both organs, the rules on complaints
are still missing. -/
def underLey158 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2023, month := 5, day := 30 }
        stop := some { year := 2025, month := 3, day := 12 } }
    general :=
      { name := "complaints-rules-missing"
        summary := "The State's administration, from the law on the Contraloría of 2022 until the \
          law on complaints of 2023."
        basis := [a61, a156, a160, f12, f48, f49, c3, c102]
        searched := searches
        outcome := fun _ _ => .undetermined [complaints] } }

/-- From 13 March 2025: the law on complaints gives them to a unit inside each body, and no law read
sets up an ombudsman. The citations are evidence of what exists. -/
def underLey167 : Rule Local Answer :=
  { inForce := { start := { year := 2025, month := 3, day := 13 } }
    general :=
      { name := "no-ombudsman"
        summary := "The State's administration, since the law on complaints of 2023."
        basis := [a61, a156, a160, f12, f48, f49, c3, c102, q1, q9, q9under, q12, q44]
        searched := searches
        outcome := fun _ _ =>
          .noRule searches
            [a61, a156, a160, f12, f48, f49, c3, c102, q1, q9, q9under, q12, q44] } }

/-- Cuba's ombudsman cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [underLey83, underLey160, underLey158, underLey167] }

end OWL.World.CU.Cells.GovOversightOmbudsman
