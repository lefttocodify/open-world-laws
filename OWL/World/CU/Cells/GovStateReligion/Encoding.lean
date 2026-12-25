import OWL.World.CU.Cells.GovStateReligion.Local

/-!
# Cuba's state religion: the encoding

The Constitution of 1976, as its reform of 1992 left it, separates religious institutions from the
State and gives citizens access to every office of the State without distinction of religious
belief. So from 13 July 1992 to 9 April 2019 the State has no religion, and no office may require a
belief.

Article 15 of the Constitution of 2019 says that the Cuban State is secular and that religious
institutions are separate from it, so the State has no religion. From then on no provision that the
text mirror holds requires a belief for any office, and none forbids such a requirement in so many
words: whether articles 42, 57 and 80 h) forbid it is left to a person.

Articles 147, 188, 207 and 214 leave requirements for offices to the law, so the versions follow
those laws: Ley 72/1992 and then, from 13 July 2019, Ley 127/2019 on elections; Ley 82/1997 with
Decreto-Ley 195/1999 and then, from 1 January 2022, Ley 140/2021 on the courts; and, from 16 January
2020, Ley 132/2019 on the municipal assemblies. None requires a belief. The Labour Codes, Ley
116/2013 and, from 25 September 2026, Ley 189/2026, bar discrimination for religious belief in
employment, and whether they reach every public office is left to a person too.

The rules on cuadros, who hold the posts of direction, and on designated officials are
Decretos-Leyes 196 and 197 of 1999, then Decreto-Ley 13/2020 with Decreto Presidencial 208/2021
from 17 June 2021, and Decreto-Ley 67/2022 from 27 March 2023. None requires a religion. From 2021
a cuadro has to be identified with the ideology of the Revolution, which the Decreto Presidencial
explains by political ideas. Those rules let other rules add requirements and hold cuadros to a code
of ethics, and none of these is in the mirror. Neither is the Reglamento of 2013 for the municipal
assemblies of two provinces. The one of 1995 for the others sets no requirement for their Secretary.
-/

namespace OWL.World.CU.Cells.GovStateReligion

open OWL OWL.Topics.Gov.StateReligion.V1

/-- Constitution of 1976, article 8 as printed since 1992, second paragraph: religious institutions
are separate from the State, and the different beliefs have equal consideration. -/
def p8 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-8-de-1992"
    version := "1992-07-13", language := "es"
    quote := "En la República de Cuba, las instituciones religiosas están separadas del Estado. \
      Las distintas creencias y religiones gozan de igual consideración." }

/-- Constitution of 1976, article 42 as printed since 1992, first paragraph: discrimination on
grounds of religious belief is banned. The mirror's id keeps the number of 1976. -/
def p42 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-41"
    version := "1992-07-13", language := "es"
    quote := "La discriminación por motivo de raza, color de la piel, sexo, origen nacional, \
      creencias religiosas y cualquier otra lesiva a la dignidad humana está proscrita y es \
      sancionada por la ley." }

/-- Constitution of 1976, article 43 as printed since 1992, opening words: rights of citizens
without distinction of religious belief. The mirror's id keeps the number of 1976. -/
def p43 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-42"
    version := "1992-07-13", language := "es"
    quote := "El Estado consagra el derecho conquistado por la Revolución de que los ciudadanos, \
      sin distinción de raza, color de la piel, sexo, creencias religiosas, origen nacional y \
      cualquier otra lesiva a la dignidad humana:" }

/-- Constitution of 1976, article 43 as printed since 1992, first of those rights: access to every
office of the State. -/
def p43offices : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-42"
    version := "1992-07-13", language := "es"
    quote := "tienen acceso, según méritos y capacidades, a todos los cargos y empleos del \
      Estado, de la Administración Pública y de la producción y prestación de servicios;" }

/-- Constitution, article 15, second paragraph: the State is secular, and religious institutions
are separate from it. -/
def a15 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-15", version := "2019-04-10"
    language := "es"
    quote := "El Estado cubano es laico. En la República de Cuba las instituciones religiosas y \
      asociaciones fraternales están separadas del Estado y todas tienen los mismos derechos y \
      deberes." }

/-- Constitution, article 42, first paragraph: equality before the law, with no discrimination on
grounds of religious belief. -/
def a42 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-42", version := "2019-04-10"
    language := "es"
    quote := "Todas las personas son iguales ante la ley, reciben la misma protección y trato de \
      las autoridades y gozan de los mismos derechos, libertades y oportunidades, sin ninguna \
      discriminación por razones de sexo, género, orientación sexual, identidad de género, edad, \
      origen étnico, color de la piel, creencia religiosa, discapacidad, origen nacional o \
      territorial, o cualquier otra condición o circunstancia personal que implique distinción \
      lesiva a la dignidad humana." }

/-- Constitution, article 57: the right to profess religious beliefs or none. -/
def a57 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-57", version := "2019-04-10"
    language := "es"
    quote := "Toda persona tiene derecho a profesar o no creencias religiosas, a cambiarlas y a \
      practicar la religión de su preferencia, con el debido respeto a las demás y de conformidad \
      con la ley." }

/-- Constitution, article 80, opening words: the right of Cuban citizens to take part in the power
of the State, in keeping with the Constitution and the laws. -/
def a80 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-80", version := "2019-04-10"
    language := "es"
    quote := "Los ciudadanos cubanos tienen derecho a participar en la conformación, ejercicio y \
      control del poder del Estado; en razón a esto pueden, de conformidad con la Constitución y \
      las leyes:" }

/-- Constitution, article 80 h): to hold public functions and offices. -/
def a80offices : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-80", version := "2019-04-10"
    language := "es"
    quote := "h) desempeñar funciones y cargos públicos; y" }

/-- Ley 127/2019, the electoral law, article 11, opening words: who may be elected. Its items a) to
h) give the requirements of each elected office. -/
def e11 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-11", version := "2019-07-13"
    language := "es"
    quote := "El ciudadano cubano en pleno goce de sus derechos civiles y políticos es elegible si \
      en cada caso cumple los requisitos siguientes:" }

/-- Ley 127/2019, the electoral law, article 25.1: the requirements for electoral authorities. -/
def e25 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-25", version := "2019-07-13"
    language := "es"
    quote := "Para ocupar responsabilidades como integrante de un Consejo Electoral, Comisión o \
      Mesa del Colegio Electoral se requiere estar en el pleno goce de los derechos civiles y \
      políticos, no ocupar cargos de elección popular y gozar de buen concepto público, según lo \
      establecido en esta Ley." }

/-- Reglamento of the municipal assemblies of 1995, until 15 January 2020, article 7 c): the
assembly appoints and replaces its Secretary. No article sets a requirement for that officer. -/
def r7 : Cite :=
  { source := "CU", provision := "go-1995-ex4-reglamento-p22/articulo-7", version := "1995-09-13"
    language := "es"
    quote := "c) designar y sustituir al secretario de la Asamblea;" }

/-- Ley 132/2019, on the municipal assemblies, article 14.1: the President and Vice-President are
elected under the requirements of the electoral law. -/
def m14 : Cite :=
  { source := "CU", provision := "goc-2020-48-ex5/articulo-14", version := "2020-01-16"
    language := "es"
    quote := "elige de entre sus delegados a su Presidente y Vicepresidente, de conformidad con \
      los requisitos y el procedimiento previsto en la Ley Electoral." }

/-- Ley 132/2019, article 14.2: the President proposes the Secretary, and the assembly votes. -/
def m14secretary : Cite :=
  { source := "CU", provision := "goc-2020-48-ex5/articulo-14", version := "2020-01-16"
    language := "es"
    quote := "una vez en posesión de su cargo el Presidente electo propone a quien debe ocupar el \
      cargo de Secretario, de no haber objeción, lo somete a votación ordinaria." }

/-- Ley 140/2021, on the courts, article 59.1, opening words: the general requirements for a
magistrate or a professional judge, which its items a) to c) give. -/
def j59 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-59", version := "2022-01-01"
    language := "es"
    quote := "Para ser elegido magistrado o juez profesional, se exigen los requisitos generales \
      siguientes:" }

/-- Ley 140/2021, article 60.1, opening words: the years of practice for the same offices. -/
def j60 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-60", version := "2022-01-01"
    language := "es"
    quote := "para ser elegido magistrado o juez profesional es necesario haber ejercido como \
      jurista o en la docencia en las facultades o carreras de Derecho durante:" }

/-- Ley 140/2021, article 124.1, opening words: the requirements for a lay judge, which its items
and article 124.2 give. -/
def j124 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-124", version := "2022-01-01"
    language := "es"
    quote := "Para desempeñar la función de juez lego, se requiere:" }

/-- Ley 140/2021, sixth final provision: the day the law came into force. -/
def jstart : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/disposicion-final-sexta"
    version := "2022-01-01", language := "es"
    quote := "Esta Ley entra en vigor el primero de enero de 2022." }

/-- Ley 72/1992, the electoral law until 12 July 2019, article 10, opening words: who may be
elected. Its items a) to f) give the requirements of each elected office. -/
def o10 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-10", version := "1992-11-02"
    language := "es"
    quote := "Todo cubano que esté en pleno goce de sus derechos políticos, posea un nivel de \
      instrucción adecuado y reúna, en cada caso, las condiciones que se especifican en los \
      párrafos siguientes, será elegible:" }

/-- Ley 72/1992, article 32: the requirement for a member of an electoral commission. -/
def o32 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-32", version := "1992-11-02"
    language := "es"
    quote := "Para ser miembro de una Comisión Electoral se requiere estar en el pleno goce de \
      sus derechos electorales, según lo establecido en esta Ley." }

/-- Ley 82/1997, on the courts until 31 December 2021, article 42.1, opening words: the
requirements for a professional judge. -/
def k42 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-42", version := "1998-01-01"
    language := "es"
    quote := "Para ser elegido juez profesional de los Tribunales Populares, se exigen los \
      requisitos siguientes:" }

/-- Ley 82/1997, article 43.1, opening words: the requirements for a lay judge. -/
def k43 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-43", version := "1998-01-01"
    language := "es"
    quote := "Para desempeñar la función de juez lego de cualquier tribunal, se exigen los \
      requisitos siguientes:" }

/-- Decreto-Ley 195/1999, on the choice of lay judges, article 6.1, opening words: the same
requirements, with Cuban citizenship. -/
def y6 : Cite :=
  { source := "CU", provision := "go-1999-o52-decreto-ley-195/articulo-6", version := "1999-12-25"
    language := "es"
    quote := "Para desempeñar la función de juez lego de los tribunales populares se exigen los \
      requisitos siguientes:" }

/-- Ley 116/2013, the Labour Code until 24 September 2026, article 2 b): the right to obtain a job
with no discrimination for religious beliefs. -/
def w2 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-2", version := "2014-06-18"
    language := "es"
    quote := "sin discriminación por el color de la piel, género, creencias religiosas, \
      orientación sexual, origen territorial, discapacidad y cualquier otra distinción lesiva a \
      la dignidad humana." }

/-- Ley 116/2013, article 5, second paragraph: the Code applies to designated and elected posts only
where their specific legislation does not say otherwise. -/
def w5 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-5", version := "2014-06-18"
    language := "es"
    quote := "Las regulaciones de este Código y sus disposiciones complementarias son de \
      aplicación a los sujetos del párrafo anterior, en lo que no se opongan a lo establecido \
      en su legislación específica." }

/-- Ley 189/2026, the Labour Code from 25 September 2026, article 5.3: the same limit as article 5
of the earlier Code. -/
def n5 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-5", version := "2026-09-25"
    language := "es"
    quote := "Las regulaciones de este Código y sus disposiciones normativas complementarias \
      son de aplicación a los sujetos relacionados en los apartados 1 y 2 de este artículo, en \
      lo que no se opongan a lo establecido en su legislación específica." }

/-- Ley 189/2026, article 11 g): equal opportunities at work, with no discrimination for religious
belief. -/
def n11 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-11", version := "2026-09-25"
    language := "es"
    quote := "La persona trabajadora disfruta de igualdad de oportunidades laborales y un trato \
      justo en el trabajo, sin discriminación por razones de sexo, género, orientación sexual, \
      identidad de género, edad, origen étnico, color de la piel, creencia religiosa," }

/-- Ley 189/2026, article 13.2: a rule that breaches equality in employment is void. -/
def n13 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-13", version := "2026-09-25"
    language := "es"
    quote := "Es nula cualquier cláusula, disposición normativa, práctica del empleador o de \
      actuación de la persona trabajadora, que sea incompatible o vulnere los principios de \
      igualdad y no discriminación en el empleo," }

/-- Ley 189/2026, article 316 a): discriminatory requirements in a call for a vacant post count as
discrimination. -/
def n316 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-316", version := "2026-09-25"
    language := "es"
    quote := "Establecer requisitos con aspectos discriminatorios en las convocatorias a cargos \
      vacantes;" }

/-- Decreto-Ley 196/1999, on cuadros until 16 June 2021, article 12, opening words: the general
requirements for a cuadro, which its items a) to g) give. -/
def b12 : Cite :=
  { source := "CU", provision := "go-1999-ex4-decreto-ley-196/articulo-12", version := "2000-04-15"
    language := "es"
    quote := "Los requisitos generales que necesitan cumplir los cuadros, para ocupar cualquier \
      cargo son:" }

/-- Decreto-Ley 197/1999, on designated managers and officials until 26 March 2023, article 7,
opening words: the least general requirements for their posts, which its items a) to f) give. -/
def d7 : Cite :=
  { source := "CU", provision := "go-1999-ex4-decreto-ley-197/articulo-7", version := "2000-04-15"
    language := "es"
    quote := "Los requisitos o condiciones generales mínimos para ocupar y permanecer en los \
      cargos de dirigentes y de funcionarios son:" }

/-- Decreto-Ley 13/2020, on cuadros, article 18, opening words: the general requirements for a
cuadro, which its items a) to j) give. -/
def c18 : Cite :=
  { source := "CU", provision := "goc-2021-279-o30/articulo-18", version := "2021-06-17"
    language := "es"
    quote := "Los requisitos generales que necesitan cumplir los cuadros para desempeñar los \
      cargos son:" }

/-- Decreto-Ley 13/2020, article 18 a): to be identified with the ideology of the Revolution. -/
def c18ideology : Cite :=
  { source := "CU", provision := "goc-2021-279-o30/articulo-18", version := "2021-06-17"
    language := "es"
    quote := "a) Estar identificado con la ideología y los principios éticos de la Revolución \
      cubana, y actuar con modestia, sencillez, transparencia, honradez y la debida discreción;" }

/-- Decreto-Ley 13/2020, article 18.1, opening words, in the wording that Decreto-Ley 58/2021 gave
it: the same requirements. -/
def c18since2022 : Cite :=
  { source := "CU", provision := "goc-2021-279-o30/articulo-18", version := "2022-01-22"
    language := "es"
    quote := "Los requisitos generales que necesitan cumplir los cuadros para desempeñar los \
      cargos son:" }

/-- Decreto-Ley 13/2020, article 18.1 a), in the wording that Decreto-Ley 58/2021 gave it: the same
words on the ideology of the Revolution. -/
def c18ideologySince2022 : Cite :=
  { source := "CU", provision := "goc-2021-279-o30/articulo-18", version := "2022-01-22"
    language := "es"
    quote := "a) Estar identificado con la ideología y los principios éticos de la Revolución \
      cubana, y actuar con modestia, sencillez, transparencia, honradez y la debida discreción;" }

/-- Decreto Presidencial 208/2021, the Reglamento of Decreto-Ley 13, article 21 a): what the
requirement on the ideology of the Revolution covers. -/
def g21 : Cite :=
  { source := "CU", provision := "goc-2021-280-o30/articulo-21", version := "2021-06-17"
    language := "es"
    quote := "Contempla asumir conductas patrióticas y acorde con el conjunto de ideas políticas \
      que caracterizan a nuestra Revolución;" }

/-- Decreto-Ley 67/2022, on officials and other designated workers, article 7.1, opening words: what
they need beyond the fitness that the Labour Code asks for, which its items a) to c) give. -/
def f7 : Cite :=
  { source := "CU", provision := "goc-2022-1166-o133/articulo-7", version := "2023-03-27"
    language := "es"
    quote := "Los funcionarios y trabajadores designados, en adición a los requisitos de \
      idoneidad demostrada establecidos en el Código de Trabajo, deben poseer los siguientes:" }

/-- Where a requirement of a belief for an office was searched for, and for what. -/
abbrev searches : List String :=
  ["text mirror, CU at 1ab9e64, every provision of its 172 norms: relig, creencia, \
    confesi, iglesia, católic, culto, laic, Dios, fe, profes, juram, jura, promet",
   "text mirror, CU at 1ab9e64, every provision of the forty-nine norms on public offices, the \
    courts and defence that the notes list, and of Ley 116/2013 and Ley 189/2026: cargo, requisit, \
    se requiere, discrimina, ideolog, ideológ, conciencia"]

/-- Whether the Constitution forbids an office to require a belief. -/
def forbidden : Blocker :=
  .human a42 "sin ninguna discriminación por razones de"
    "Whether article 42, with articles 57 and 80 h), forbids an office to require its holder to \
      profess a religion: no article of the Constitution requires a belief for any office, and \
      none forbids such a requirement in so many words."

/-- Whether the Labour Code of 2013 forbids a public office to require a belief. -/
def labour2013 : Blocker :=
  .human w5 "en lo que no se opongan a lo establecido en su legislación específica"
    "Whether the principle of article 2 b) of the Labour Code of 2013, Ley 116/2013, that a job is \
      obtained with no discrimination for religious beliefs, forbids every public office to \
      require a belief: article 5 leaves how designated and elected posts are taken up to their \
      specific legislation, and applies the Code to them only where it is not opposed to that."

/-- Whether the Labour Code of 2026 forbids a public office to require a belief. -/
def labour2026 : Blocker :=
  .human n5 "en lo que no se opongan a lo establecido en su legislación específica"
    "Whether articles 11 g), 13 and 316 a) of the Labour Code of 2026, Ley 189/2026, which bar \
      discrimination for religious belief in employment and count discriminatory requirements in \
      a call for a vacant post as such, reach every public office: article 5 leaves how \
      designated and elected posts are taken up to their specific legislation, and applies the \
      Code to them only where it is not opposed to that."

/-- The rules that could add a requirement for cuadros and designated officials until 16 June 2021,
which the text mirror does not hold. -/
def added1999 : Blocker :=
  .gap "the rules that could add a requirement for a post to those of article 12 of the \
    Decreto-Ley 196/1999, on cuadros, and article 7 of the Decreto-Ley 197/1999, on designated \
    officials, from 10 April 2019 to 16 June 2021: the regulations of organs, bodies and national \
    entities to which both articles leave further requirements; the Código de Ética de los \
    Cuadros del Estado, which article 2 of the 196 has every cuadro commit to; the Acuerdo 3670 \
    of 29 March 2000 and the Acuerdo of the Consejo de Estado of 22 July 2010, which the fourth \
    final provision of the Decreto-Ley 13/2020 repealed; the rules of the ministries of the armed \
    forces and the interior, under the sixth special provision of the 196 and the second of the \
    197; the complementary provisions of the Ministry of Labour, under the second final provision \
    of the 197; and the Reglamento of the Ley 107/2009, to which its article 41.1 e) leaves \
    further requirements for contralores; none of which the text mirror holds"

/-- The rules that could add a requirement for cuadros and designated officials from 17 June 2021 to
26 March 2023, which the text mirror does not hold. -/
def added2021 : Blocker :=
  .gap "the rules that could add a requirement for a post to those of article 18 of the \
    Decreto-Ley 13/2020, on cuadros, and article 7 of the Decreto-Ley 197/1999, on designated \
    officials, from 17 June 2021 to 26 March 2023: the internal regulations on cuadros of organs, \
    national entities and local organs, under article 19 of the 13; the Código de Ética de los \
    Cuadros del Estado Cubano, which articles 27 and 28 of the 13 have every cuadro follow; the \
    regulations of organs, bodies and national entities, under article 7 of the 197; the rules of \
    the ministries of the armed forces and the interior, under the third final provision of the \
    13 and the second special provision of the 197; the complementary provisions of the Ministry \
    of Labour, under the second final provision of the 197; and the Reglamento of the Ley \
    107/2009, to which its article 41.1 e) leaves further requirements for contralores; none of \
    which the text mirror holds"

/-- The rules that could add a requirement for cuadros and designated officials from 27 March 2023,
which the text mirror does not hold. -/
def added2023 : Blocker :=
  .gap "the rules that could add a requirement for a post to those of article 18 of the \
    Decreto-Ley 13/2020, on cuadros, and article 7 of the Decreto-Ley 67/2022, on officials and \
    other designated workers, from 27 March 2023: the internal regulations on cuadros of organs, \
    national entities and local organs, under article 19 of the 13; the code of ethics that \
    articles 27 and 28 of the 13 have every cuadro follow, and the Decreto Presidencial 711/2023, \
    which renamed it from 15 January 2024; the resolutions of the heads of the organs of the \
    State, under article 7.3 of the 67; the specific legislation on designated posts in the \
    courts, the Fiscalía, the Contraloría, the customs and any other body that the law sets \
    apart, under the second special provision of the 67, beyond the laws and regulations on the \
    first three that the text mirror holds, and with it, from 19 October 2023, the provision of \
    the Fiscal General that articles 78.1 and 119.2 of the Decreto Presidencial 679/2023 name; \
    the rules of the ministries of the armed forces and the interior, under the third final \
    provision of the 13 and the first of the 67; and, until 29 May 2023, the Reglamento of the \
    Ley 107/2009, to which its article 41.1 e) leaves further requirements for contralores; none \
    of which the text mirror holds"

/-- The Reglamento of the municipal assemblies of two provinces, in force until 15 January 2020,
which the text mirror does not hold. -/
def assemblies2013 : Blocker :=
  .gap "the requirements for the Secretary of a municipal assembly in the provinces of Artemisa \
    and Mayabeque, which article 188 of the Constitution leaves to the law, from 10 April 2019 to \
    15 January 2020: the Reglamento of the municipal assemblies of those two provinces of 4 \
    October 2013, which the first final provision of the Ley 132/2019 repealed, and which the \
    text mirror does not hold"

/-- The rule under the Constitution of 1976 as reformed in 1992: religious institutions separate
from the State, and every office of the State open to citizens without distinction of belief. -/
def underConstitution1976 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1992, month := 7, day := 13 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "separate-state"
        summary := "Cuba under the Constitution of 1976 as reformed in 1992, which separates \
          religious institutions from the State and opens every office to citizens of any belief."
        basis := [p8, p42, p43, p43offices]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [p8]
              tests := .determined [] [p43, p43offices, p42] }
            [p8, p42, p43, p43offices] } }

/-- The rule under the Constitution of 2019 until the electoral law of that year: a secular State,
and laws on elections and on the courts whose requirements name no belief. -/
def underOldElectoralLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "secular-state"
        summary := "Cuba, whose State is secular, from the Constitution of 2019 until the \
          electoral law of that year."
        basis := [a15, a42, a57, a80, a80offices, o10, o32, r7, k42, k43, y6, b12, d7, w2, w5]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a15]
              tests := .undetermined [forbidden, labour2013, assemblies2013, added1999] }
            [a15, a42, a57, a80, a80offices, o10, o32, r7, k42, k43, y6, b12, d7, w2, w5] } }

/-- The rule from the electoral law of 2019, whose requirements for offices name no belief, until
the law on the municipal assemblies. -/
def underLey127 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 7, day := 13 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "secular-state-since-ley-127"
        summary := "Cuba, whose State is secular, from the electoral law of 2019 until the law on \
          the municipal assemblies."
        basis := [a15, a42, a57, a80, a80offices, e11, e25, r7, k42, k43, y6, b12, d7, w2, w5]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a15]
              tests := .undetermined [forbidden, labour2013, assemblies2013, added1999] }
            [a15, a42, a57, a80, a80offices, e11, e25, r7, k42, k43, y6, b12, d7, w2, w5] } }

/-- The rule from the law on the municipal assemblies, which states no requirement of its own for
their officers, until the decree-law on cuadros of 2020. -/
def underLey132 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2021, month := 6, day := 16 } }
    general :=
      { name := "secular-state-since-ley-132"
        summary := "Cuba, whose State is secular, from the law on the municipal assemblies until \
          the decree-law on cuadros of 2020."
        basis := [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary, k42, k43, y6, b12,
          d7, w2, w5]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a15]
              tests := .undetermined [forbidden, labour2013, added1999] }
            [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary, k42, k43, y6, b12, d7,
              w2, w5] } }

/-- The rule from the decree-law on cuadros of 2020, which asks them to be identified with the
ideology of the Revolution and names no religion, until the law on the courts of 2021. -/
def underDecree13 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 6, day := 17 }
        stop := some { year := 2021, month := 12, day := 31 } }
    general :=
      { name := "secular-state-since-decreto-ley-13"
        summary := "Cuba, whose State is secular, from the decree-law on cuadros of 2020 until the \
          law on the courts of 2021."
        basis := [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary, k42, k43, y6, c18,
          c18ideology, g21, d7, w2, w5]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a15]
              tests := .undetermined [forbidden, labour2013, added2021] }
            [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary, k42, k43, y6, c18,
              c18ideology, g21, d7, w2, w5] } }

/-- The rule from the law on the courts of 2021, whose requirements for judges name no belief, until
the new wording of the requirements for cuadros. -/
def underLey140 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 1, day := 1 }
        stop := some { year := 2022, month := 1, day := 21 } }
    general :=
      { name := "secular-state-since-ley-140"
        summary := "Cuba, whose State is secular, from the law on the courts of 2021 until the new \
          wording of the requirements for cuadros."
        basis := [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary, j59, j60, j124,
          jstart, c18, c18ideology, g21, d7, w2, w5]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a15]
              tests := .undetermined [forbidden, labour2013, added2021] }
            [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary, j59, j60, j124, jstart,
              c18, c18ideology, g21, d7, w2, w5] } }

/-- The rule from the new wording of the requirements for cuadros, which keeps the words on the
ideology of the Revolution, until the decree-law on designated officials of 2022. -/
def underDecree58 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 1, day := 22 }
        stop := some { year := 2023, month := 3, day := 26 } }
    general :=
      { name := "secular-state-since-decreto-ley-58"
        summary := "Cuba, whose State is secular, from the new wording of the requirements for \
          cuadros until the decree-law on designated officials of 2022."
        basis := [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary, j59, j60, j124,
          jstart, c18since2022, c18ideologySince2022, g21, d7, w2, w5]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a15]
              tests := .undetermined [forbidden, labour2013, added2021] }
            [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary, j59, j60, j124, jstart,
              c18since2022, c18ideologySince2022, g21, d7, w2, w5] } }

/-- The rule from the decree-law on designated officials of 2022, whose requirements name no belief,
until the Labour Code of 2026. -/
def underDecree67 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2023, month := 3, day := 27 }
        stop := some { year := 2026, month := 9, day := 24 } }
    general :=
      { name := "secular-state-since-decreto-ley-67"
        summary := "Cuba, whose State is secular, from the decree-law on designated officials of \
          2022 until the Labour Code of 2026."
        basis := [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary, j59, j60, j124,
          jstart, c18since2022, c18ideologySince2022, g21, f7, w2, w5]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a15]
              tests := .undetermined [forbidden, labour2013, added2023] }
            [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary, j59, j60, j124, jstart,
              c18since2022, c18ideologySince2022, g21, f7, w2, w5] } }

/-- The rule since the Labour Code of 2026, which bars discriminatory requirements in calls for
vacant posts: whether it reaches every public office is left to a person. -/
def underLey189 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 9, day := 25 } }
    general :=
      { name := "secular-state-since-ley-189"
        summary := "Cuba, whose State is secular, since the Labour Code of 2026."
        basis := [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary, j59, j60, j124,
          jstart, c18since2022, c18ideologySince2022, g21, f7, n5, n11, n13, n316]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a15]
              tests := .undetermined [forbidden, labour2026, added2023] }
            [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary, j59, j60, j124, jstart,
              c18since2022, c18ideologySince2022, g21, f7, n5, n11, n13, n316] } }

/-- Cuba's state-religion cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1992, month := 7, day := 13 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [underConstitution1976, underOldElectoralLaw, underLey127, underLey132,
      underDecree13, underLey140, underDecree58, underDecree67, underLey189] }

end OWL.World.CU.Cells.GovStateReligion
