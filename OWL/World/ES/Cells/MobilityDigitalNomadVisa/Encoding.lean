import OWL.World.ES.Cells.MobilityDigitalNomadVisa.Local

/-!
# Spain's remote work visa: the encoding

From 23 December 2022 the Ley 14/2013 adds international teleworkers to the foreigners whose entry
and stay it facilitates: a visa for those not resident in Spain, and an authorisation for those in
Spain regularly. A professional with three years of experience may apply, and so may a graduate
of a university, vocational training or a business school of recognised standing. Besides the
general requirements of article 62.3, article 74 ter asks for a company with a year of real and
continuous activity, and a relationship with it over the last three months. The thresholds of the
applicants' resources are left to the competent bodies' instructions, and the visa is issued under
a regulation of the European Union; the mirror holds neither. The authorisation is granted by
silence when it is not decided in time. From 10 May 2023 article 62.7 has a person refused whom
the competent body judges a threat. Article 61.2 says that the section does not apply to citizens
of the European Union, nor to the foreigners with rights of free movement that each of its two
wordings describes.
-/

namespace OWL.World.ES.Cells.MobilityDigitalNomadVisa

open OWL OWL.Topics.Mobility.DigitalNomadVisa.V1

/-- Article 61.1 f), from 23 December 2022: the teleworkers among the section's permits. -/
def teleworkers2022 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-61", version := "2022-12-23"
    language := "es"
    quote := "f) Teletrabajadores de carácter internacional." }

/-- Article 61.1 f), in the wording of 10 May 2023: the same words. -/
def teleworkers2023 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-61", version := "2023-05-10"
    language := "es"
    quote := "f) Teletrabajadores de carácter internacional." }

/-- Article 61.2, until 9 May 2023: the section does not apply to citizens of the Union, nor to
the foreigners to whom the law of the Union applies as beneficiaries of free movement. -/
def movement2022 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-61", version := "2022-12-23"
    language := "es"
    quote := "Lo dispuesto en esta sección no será de aplicación a los ciudadanos de la Unión \
      Europea y a aquellos extranjeros a los que les sea de aplicación el derecho de la Unión \
      Europea por ser beneficiarios de los derechos de libre circulación y residencia." }

/-- Article 61.2, from 10 May 2023: the section does not apply to citizens of the Union, nor to
the foreigners with equivalent rights of free movement under agreements with third countries. -/
def movement2023 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-61", version := "2023-05-10"
    language := "es"
    quote := "Lo dispuesto en esta sección no será de aplicación a los ciudadanos de la Unión \
      Europea y a aquellos extranjeros que disfruten de derechos de libre circulación \
      equivalentes a los de los ciudadanos de la Unión con base en acuerdos entre la Unión \
      Europea y los Estados miembros, por una parte, y terceros países, por otra." }

/-- Article 74 bis.2: who may apply. -/
def qualified : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-74-bis", version := "2022-12-23"
    language := "es"
    quote := "Podrán solicitar el visado o la autorización de teletrabajo los profesionales \
      cualificados que acrediten ser graduados o postgraduados de universidades de reconocido \
      prestigio, formación profesional y escuelas de negocios de reconocido prestigio o bien con \
      una experiencia profesional mínima de tres años." }

/-- Article 74 ter: the requirements besides those of article 62. -/
def besides : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-74-ter", version := "2022-12-23"
    language := "es"
    quote := "Deberán quedar acreditados, además de los requisitos generales del artículo 62, los \
      siguientes:" }

/-- Article 74 ter a): the company's year of activity. -/
def activity : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-74-ter", version := "2022-12-23"
    language := "es"
    quote := "a) La existencia de una actividad real y continuada durante al menos un año de la \
      empresa o grupo de empresas con la que el trabajador mantiene relación laboral o \
      profesional." }

/-- Article 74 ter c): an employment relationship over the last three months. -/
def employment : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-74-ter", version := "2022-12-23"
    language := "es"
    quote := "c) En el supuesto de una relación laboral, se deberá acreditar la existencia de la \
      misma entre el trabajador y la empresa no localizada en España durante al menos, los últimos \
      tres meses anteriores a la presentación de la solicitud" }

/-- Article 74 ter d): a business relationship over the last three months. -/
def business : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-74-ter", version := "2022-12-23"
    language := "es"
    quote := "d) En el supuesto de la existencia de una relación profesional, se deberá acreditar \
      que el trabajador tiene relación mercantil con una o varias empresas no localizadas en \
      España durante, al menos, los tres últimos meses" }

/-- Article 74 quater.1: the visa, for those not resident in Spain. -/
def abroad : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-74-quater", version := "2022-12-23"
    language := "es"
    quote := "Los extranjeros no residentes en España, que se propongan residir en territorio \
      español con el fin de teletrabajar a distancia para una empresa no ubicada en España, \
      solicitarán el visado para teletrabajo de carácter internacional" }

/-- Article 74 quinquies.1: the authorisation, for those in Spain regularly. -/
def regular : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-74-quinquies", version := "2022-12-23"
    language := "es"
    quote := "Aquellos extranjeros que se hallen en España de forma regular o que hayan accedido \
      mediante el visado previsto en el artículo anterior, podrán solicitar una autorización de \
      residencia con el fin de teletrabajar a distancia para una empresa localizada en el \
      extranjero" }

/-- Article 75.4, from 4 September 2018: residence visas follow Regulation (EU) 265/2010. -/
def issued : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-75", version := "2018-09-04"
    language := "es"
    quote := "Los visados de residencia previstos en esta sección se expedirán conforme a lo \
      dispuesto en el Reglamento (UE) 265/2010 del Parlamento Europeo y del Consejo, de 25 de \
      marzo de 2010" }

/-- Article 76.1, from 23 December 2022: silence grants the authorisation. -/
def silence2022 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-76", version := "2022-12-23"
    language := "es"
    quote := "Si no se resuelve en dicho plazo, la autorización se entenderá estimada por silencio \
      administrativo." }

/-- Article 76.1, in the wording of 10 May 2023: the same words. -/
def silence2023 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-76", version := "2023-05-10"
    language := "es"
    quote := "Si no se resuelve en dicho plazo, la autorización se entenderá estimada por silencio \
      administrativo." }

/-- Article 62.3, from 23 December 2022: the requirements for residence visas and authorisations. -/
def general2022 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2022-12-23"
    language := "es"
    quote := "así como para las autorizaciones de residencia, el solicitante deberá acreditar el \
      cumplimiento de los siguientes requisitos:" }

/-- Article 62.3, in the wording of 10 May 2023: the same words. -/
def general2023 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2023-05-10"
    language := "es"
    quote := "así como para las autorizaciones de residencia, el solicitante deberá acreditar el \
      cumplimiento de los siguientes requisitos:" }

/-- Article 62.3 a), from 23 December 2022. -/
def irregular2022 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2022-12-23"
    language := "es"
    quote := "a) No encontrarse irregularmente en territorio español." }

/-- Article 62.3 a), in the wording of 10 May 2023. -/
def irregular2023 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2023-05-10"
    language := "es"
    quote := "a) No encontrarse irregularmente en territorio español." }

/-- Article 62.3 b), from 23 December 2022: over 18. -/
def adult2022 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2022-12-23"
    language := "es"
    quote := "b) Ser mayor de 18 años." }

/-- Article 62.3 b), in the wording of 10 May 2023: over 18. -/
def adult2023 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2023-05-10"
    language := "es"
    quote := "b) Ser mayor de 18 años." }

/-- Article 62.3 c), from 23 December 2022: no criminal record. -/
def record2022 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2022-12-23"
    language := "es"
    quote := "c) Carecer de antecedentes penales en España y en los países donde haya residido \
      durante los dos últimos años, por delitos previstos en el ordenamiento jurídico español." }

/-- Article 62.3 c), in the wording of 10 May 2023. -/
def record2023 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2023-05-10"
    language := "es"
    quote := "c) Carecer de antecedentes penales en España y en los países donde haya residido \
      durante los dos últimos años, por delitos previstos en el ordenamiento jurídico español." }

/-- Article 62.3 d), from 23 December 2022. -/
def refusable2022 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2022-12-23"
    language := "es"
    quote := "d) No figurar como rechazable en el espacio territorial de países con los que España \
      tenga firmado un convenio en tal sentido." }

/-- Article 62.3 d), in the wording of 10 May 2023. -/
def refusable2023 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2023-05-10"
    language := "es"
    quote := "d) No figurar como rechazable en el espacio territorial de países con los que España \
      tenga firmado un convenio en tal sentido." }

/-- Article 62.3 e), from 23 December 2022: health insurance. -/
def insured2022 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2022-12-23"
    language := "es"
    quote := "e) Contar con un seguro público o un seguro privado de enfermedad concertado con una \
      Entidad aseguradora autorizada para operar en España." }

/-- Article 62.3 e), in the wording of 10 May 2023. -/
def insured2023 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2023-05-10"
    language := "es"
    quote := "e) Contar con un seguro público o un seguro privado de enfermedad concertado con una \
      Entidad aseguradora autorizada para operar en España." }

/-- Article 62.3 f), from 23 December 2022: sufficient resources. -/
def resources2022 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2022-12-23"
    language := "es"
    quote := "f) Contar con recursos económicos suficientes para sí y para los miembros de su \
      familia durante su periodo de residencia en España." }

/-- Article 62.3 f), in the wording of 10 May 2023. -/
def resources2023 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2023-05-10"
    language := "es"
    quote := "f) Contar con recursos económicos suficientes para sí y para los miembros de su \
      familia durante su periodo de residencia en España." }

/-- Article 62.7, from 10 May 2023: refusal of a person who may be a threat. -/
def refusal2023 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/articulo-62", version := "2023-05-10"
    language := "es"
    quote := "7. Se revocarán, denegarán o no renovarán las autorizaciones de residencia y los \
      visados previstos en esta sección cuando la persona extranjera interesada pueda representar \
      una amenaza para el orden público, la seguridad pública, la salud pública o la seguridad \
      nacional, de así valorarlo el órgano competente para resolver, con base en un informe \
      policial, del Centro Nacional de Inteligencia o del Departamento de Seguridad Nacional que \
      así lo acrediten." }

/-- The twentieth additional provision, from 23 December 2022: the instructions. -/
def empowered2022 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/disposicion-adicional-vigesima"
    version := "2022-12-23", language := "es"
    quote := "Se habilita a los órganos competentes para dictar unas instrucciones con los \
      requisitos específicos que deberán cumplir los solicitantes de los visados y autorizaciones \
      de residencia a los que se refiere esta ley." }

/-- The twentieth additional provision, from 23 December 2022: the thresholds. -/
def thresholds2022 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/disposicion-adicional-vigesima"
    version := "2022-12-23", language := "es"
    quote := "Los umbrales de los importes económicos utilizados para evaluar los recursos \
      económicos de los solicitantes se referenciarán al Salario Mínimo Interprofesional (SMI)." }

/-- The twentieth additional provision, paragraph 1, in the wording of 10 May 2023. -/
def empowered2023 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/disposicion-adicional-vigesima"
    version := "2023-05-10", language := "es"
    quote := "Se habilita a los órganos competentes para dictar unas instrucciones con los \
      requisitos específicos que deberán cumplir los solicitantes de los visados y de las \
      autorizaciones de residencia regulados en la sección 2.ª del título V." }

/-- The twentieth additional provision, paragraph 3, in the wording of 10 May 2023. -/
def thresholds2023 : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/disposicion-adicional-vigesima"
    version := "2023-05-10", language := "es"
    quote := "Los umbrales de los importes económicos utilizados para evaluar los recursos \
      económicos de los solicitantes se referenciarán al salario mínimo interprofesional." }

/-- The thirteenth final provision, from 4 September 2018: where the Act is silent. -/
def supplied : Cite :=
  { source := "ES", provision := "boe-a-2013-10074/disposicion-final-decimotercera"
    version := "2018-09-04", language := "es"
    quote := "En lo no previsto en esta Ley, en relación con la movilidad internacional, será de \
      aplicación la Ley Orgánica 4/2000, de 11 de enero, sobre Derechos y Libertades de los \
      Extranjeros en España y su integración social." }

/-- Whether a graduate of fewer than three years' experience may apply turns on the standing of
their school, which the Act leaves to a person. -/
def standing : Blocker :=
  .human qualified "de reconocido prestigio"
    "Whether the university, the vocational training or the business school the applicant \
    graduated from is of recognised standing. The Act gives no test of that standing, and its \
    words do not say whether it qualifies vocational training."

/-- The length of the relationship with the company or companies outside Spain, which the
months of remote work do not give. -/
def relationship : Blocker :=
  .fact "how long the applicant's employment or business relationship with the company or \
    companies outside Spain has lasted, which article 74 ter c) and d) of the Ley 14/2013 require \
    to cover at least the last three months before the application"

/-- The minimum income: the competent bodies' instructions, which the mirror does not hold. -/
def instructions : Blocker :=
  .gap "the instructions with the specific requirements that applicants for the visas and \
    residence authorisations must meet, which the twentieth additional provision of the Ley \
    14/2013 empowers the competent bodies to issue, with the thresholds of the amounts used to \
    assess the applicants' economic resources referred to the salario mínimo interprofesional; \
    the text mirror does not hold them, and its manifest records none"

/-- The visa: the law under which it is issued, which the mirror does not hold. -/
def visa : Blocker :=
  .gap "the Reglamento (UE) 265/2010 del Parlamento Europeo y del Consejo, de 25 de marzo de \
    2010, under which article 75.4 of the Ley 14/2013 has residence visas issued, and the Ley \
    Orgánica 4/2000, de 11 de enero, sobre Derechos y Libertades de los Extranjeros en España y \
    su integración social, which its thirteenth final provision applies to what the Act does not \
    provide: the Act does not say whether the visa must be issued once the requirements are met, \
    and the text mirror holds neither"

/-- From 10 May 2023: the competent body's judgment of whether the person may be a threat. -/
def judgment : Blocker :=
  .human refusal2023 "de así valorarlo el órgano competente para resolver"
    "Whether the person may be a threat to public order, public security, public health or \
    national security, which the body competent to decide judges on a report of the police, the \
    Centro Nacional de Inteligencia or the Departamento de Seguridad Nacional."

/-- 2022: a citizen of the European Union, to whom the section does not apply. -/
def citizen2022 : Exception Local Answer :=
  { name := "union-citizen"
    summary := "A citizen of the European Union."
    basis := [movement2022]
    applies := fun _ l => l.citizen
    outcome := fun _ _ =>
      .notApplicable "Article 61.2: the section that sets up the visa and the authorisation for \
        international telework does not apply to a citizen of the European Union." [movement2022] }

/-- 2022: a foreigner to whom the law of the Union applies as a beneficiary of the rights of free
movement and residence, to whom the section does not apply. -/
def beneficiary2022 : Exception Local Answer :=
  { name := "free-movement"
    summary := "Not a citizen of the Union; a foreigner to whom the law of the Union applies as a \
      beneficiary of the rights of free movement and residence."
    basis := [movement2022]
    applies := fun _ l => !l.citizen && l.beneficiary
    outcome := fun _ _ =>
      .notApplicable "Article 61.2: the section that sets up the visa and the authorisation for \
        international telework does not apply to a foreigner to whom the law of the European \
        Union applies as a beneficiary of the rights of free movement and residence."
        [movement2022] }

/-- 2023: a citizen of the European Union, to whom the section does not apply. -/
def citizen2023 : Exception Local Answer :=
  { name := "union-citizen"
    summary := "A citizen of the European Union."
    basis := [movement2023]
    applies := fun _ l => l.citizen
    outcome := fun _ _ =>
      .notApplicable "Article 61.2: the section that sets up the visa and the authorisation for \
        international telework does not apply to a citizen of the European Union." [movement2023] }

/-- 2023: a foreigner with rights of free movement equivalent to those of the citizens of the
Union, under agreements with third countries, to whom the section does not apply. -/
def agreement2023 : Exception Local Answer :=
  { name := "equivalent-rights"
    summary := "Not a citizen of the Union; a foreigner with rights of free movement equivalent to \
      those of the citizens of the Union, under agreements between the Union and its Member States \
      and third countries."
    basis := [movement2023]
    applies := fun _ l => !l.citizen && l.agreement
    outcome := fun _ _ =>
      .notApplicable "Article 61.2: the section that sets up the visa and the authorisation for \
        international telework does not apply to a foreigner who enjoys rights of free movement \
        equivalent to those of the citizens of the Union under agreements between the Union and \
        its Member States and third countries." [movement2023] }

/-- 2022: an applicant with fewer than three years of experience and no degree, vocational training
or business school may not apply. -/
def noRoute2022 : Exception Local Answer :=
  { name := "no-route"
    summary := "Fewer than three years of experience, and no degree, vocational training or \
      business school."
    basis := [qualified]
    applies := fun _ l =>
      !l.citizen && !l.beneficiary && l.yearsExperience < 3 && !l.hasDegree && !l.training
    outcome := fun _ _ =>
      .determined
        { mayApply := .determined false [qualified]
          income := .undetermined [instructions]
          granted := .notApplicable "The applicant may not apply." [qualified] }
        [qualified] }

/-- 2023: an applicant with fewer than three years of experience and no degree, vocational training
or business school may not apply. -/
def noRoute2023 : Exception Local Answer :=
  { name := "no-route"
    summary := "Fewer than three years of experience, and no degree, vocational training or \
      business school."
    basis := [qualified]
    applies := fun _ l =>
      !l.citizen && !l.agreement && l.yearsExperience < 3 && !l.hasDegree && !l.training
    outcome := fun _ _ =>
      .determined
        { mayApply := .determined false [qualified]
          income := .undetermined [instructions]
          granted := .notApplicable "The applicant may not apply." [qualified] }
        [qualified] }

/-- 2022: a graduate with fewer than three years of experience: the standing of the school is left
to a person, and so is the grant, with what else stands in its way once that is settled. -/
def standing2022 : Exception Local Answer :=
  { name := "recognised-standing"
    summary := "Fewer than three years of experience, and a degree, vocational training or a \
      business school."
    basis :=
      [qualified, general2022, adult2022, resources2022, irregular2022, record2022, refusable2022,
        insured2022, besides, activity, employment, business, abroad, issued, supplied, regular,
        silence2022, empowered2022]
    applies := fun _ l =>
      !l.citizen && !l.beneficiary && l.yearsExperience < 3 && (l.hasDegree || l.training)
    outcome := fun _ l =>
      .determined
        { mayApply := .undetermined [standing]
          income := .undetermined [instructions]
          granted :=
            if l.age < 18 || !l.meetsIncome || l.unmet then .undetermined [standing]
            else if l.monthsRemote < 3 then
              (if l.inSpain then .undetermined [standing, relationship, instructions]
                else .undetermined [standing, relationship, visa, instructions])
            else if l.inSpain then .undetermined [standing, instructions]
            else .undetermined [standing, visa, instructions] }
        [qualified] }

/-- 2023: as in 2022, with the judgment of article 62.7. -/
def standing2023 : Exception Local Answer :=
  { name := "recognised-standing"
    summary := "Fewer than three years of experience, and a degree, vocational training or a \
      business school."
    basis :=
      [qualified, general2023, adult2023, resources2023, irregular2023, record2023, refusable2023,
        insured2023, besides, activity, employment, business, refusal2023, abroad, issued, supplied,
        regular, silence2023, empowered2023]
    applies := fun _ l =>
      !l.citizen && !l.agreement && l.yearsExperience < 3 && (l.hasDegree || l.training)
    outcome := fun _ l =>
      .determined
        { mayApply := .undetermined [standing]
          income := .undetermined [instructions]
          granted :=
            if l.age < 18 || !l.meetsIncome || l.unmet then .undetermined [standing]
            else if l.monthsRemote < 3 then
              (if l.threat then
                (if l.inSpain then .undetermined [standing, relationship, judgment, instructions]
                  else .undetermined [standing, relationship, judgment, visa, instructions])
              else if l.inSpain then .undetermined [standing, relationship, instructions]
              else .undetermined [standing, relationship, visa, instructions])
            else if l.threat then
              (if l.inSpain then .undetermined [standing, judgment, instructions]
                else .undetermined [standing, judgment, visa, instructions])
            else if l.inSpain then .undetermined [standing, instructions]
            else .undetermined [standing, visa, instructions] }
        [qualified] }

/-- 2022: an applicant under 18 who may apply does not get the permit. -/
def minor2022 : Exception Local Answer :=
  { name := "under-age"
    summary := "Three years of experience or more, and under 18."
    basis := [qualified, general2022, adult2022]
    applies := fun _ l =>
      !l.citizen && !l.beneficiary && 3 ≤ l.yearsExperience && l.age < 18
    outcome := fun _ _ =>
      .determined
        { mayApply := .determined true [qualified]
          income := .undetermined [instructions]
          granted := .determined false [general2022, adult2022] }
        [qualified, adult2022] }

/-- 2023: an applicant under 18 who may apply does not get the permit. -/
def minor2023 : Exception Local Answer :=
  { name := "under-age"
    summary := "Three years of experience or more, and under 18."
    basis := [qualified, general2023, adult2023]
    applies := fun _ l =>
      !l.citizen && !l.agreement && 3 ≤ l.yearsExperience && l.age < 18
    outcome := fun _ _ =>
      .determined
        { mayApply := .determined true [qualified]
          income := .undetermined [instructions]
          granted := .determined false [general2023, adult2023] }
        [qualified, adult2023] }

/-- 2022: an applicant whose income does not meet the minimum does not get the permit. -/
def income2022 : Exception Local Answer :=
  { name := "income-too-low"
    summary := "Three years of experience or more, 18 or over, and an income below the minimum."
    basis := [qualified, general2022, resources2022]
    applies := fun _ l =>
      !l.citizen && !l.beneficiary && 3 ≤ l.yearsExperience && 18 ≤ l.age && !l.meetsIncome
    outcome := fun _ _ =>
      .determined
        { mayApply := .determined true [qualified]
          income := .undetermined [instructions]
          granted := .determined false [general2022, resources2022] }
        [qualified, resources2022] }

/-- 2023: an applicant whose income does not meet the minimum does not get the permit. -/
def income2023 : Exception Local Answer :=
  { name := "income-too-low"
    summary := "Three years of experience or more, 18 or over, and an income below the minimum."
    basis := [qualified, general2023, resources2023]
    applies := fun _ l =>
      !l.citizen && !l.agreement && 3 ≤ l.yearsExperience && 18 ≤ l.age && !l.meetsIncome
    outcome := fun _ _ =>
      .determined
        { mayApply := .determined true [qualified]
          income := .undetermined [instructions]
          granted := .determined false [general2023, resources2023] }
        [qualified, resources2023] }

/-- 2022: an applicant who fails another general requirement, or whose employer lacks a year of
activity, does not get the permit. -/
def unmet2022 : Exception Local Answer :=
  { name := "requirement-unmet"
    summary := "Three years of experience or more, 18 or over, the income, and a requirement of \
      article 62.3 a), c), d) or e) or of article 74 ter a) failed."
    basis :=
      [qualified, general2022, irregular2022, record2022, refusable2022, insured2022, besides,
        activity]
    applies := fun _ l =>
      !l.citizen && !l.beneficiary && 3 ≤ l.yearsExperience && 18 ≤ l.age && l.meetsIncome &&
        l.unmet
    outcome := fun _ _ =>
      .determined
        { mayApply := .determined true [qualified]
          income := .undetermined [instructions]
          granted :=
            .determined false
              [general2022, irregular2022, record2022, refusable2022, insured2022, besides,
                activity] }
        [qualified, general2022, besides] }

/-- 2023: an applicant who fails another general requirement, or whose employer lacks a year of
activity, does not get the permit. -/
def unmet2023 : Exception Local Answer :=
  { name := "requirement-unmet"
    summary := "Three years of experience or more, 18 or over, the income, and a requirement of \
      article 62.3 a), c), d) or e) or of article 74 ter a) failed."
    basis :=
      [qualified, general2023, irregular2023, record2023, refusable2023, insured2023, besides,
        activity]
    applies := fun _ l =>
      !l.citizen && !l.agreement && 3 ≤ l.yearsExperience && 18 ≤ l.age && l.meetsIncome && l.unmet
    outcome := fun _ _ =>
      .determined
        { mayApply := .determined true [qualified]
          income := .undetermined [instructions]
          granted :=
            .determined false
              [general2023, irregular2023, record2023, refusable2023, insured2023, besides,
                activity] }
        [qualified, general2023, besides] }

/-- 2022: fewer than three months of remote work: the relationship may be longer, which the
question does not say. -/
def short2022 : Exception Local Answer :=
  { name := "short-remote-work"
    summary := "The requirements above met, and fewer than three months of remote work."
    basis := [qualified, besides, employment, business, empowered2022]
    applies := fun _ l =>
      !l.citizen && !l.beneficiary && 3 ≤ l.yearsExperience && 18 ≤ l.age && l.meetsIncome &&
        !l.unmet && l.monthsRemote < 3
    outcome := fun _ l =>
      .determined
        { mayApply := .determined true [qualified]
          income := .undetermined [instructions]
          granted :=
            if l.inSpain then .undetermined [relationship, instructions]
            else .undetermined [relationship, visa, instructions] }
        [qualified, employment, business] }

/-- 2023: fewer than three months of remote work, with the judgment of article 62.7 where a report
says the person may be a threat. -/
def short2023 : Exception Local Answer :=
  { name := "short-remote-work"
    summary := "The requirements above met, and fewer than three months of remote work."
    basis := [qualified, besides, employment, business, empowered2023]
    applies := fun _ l =>
      !l.citizen && !l.agreement && 3 ≤ l.yearsExperience && 18 ≤ l.age && l.meetsIncome &&
        !l.unmet && l.monthsRemote < 3
    outcome := fun _ l =>
      .determined
        { mayApply := .determined true [qualified]
          income := .undetermined [instructions]
          granted :=
            if l.threat then
              (if l.inSpain then .undetermined [relationship, judgment, instructions]
                else .undetermined [relationship, judgment, visa, instructions])
            else if l.inSpain then .undetermined [relationship, instructions]
            else .undetermined [relationship, visa, instructions] }
        [qualified, employment, business] }

/-- From 10 May 2023: a report says the person may be a threat, and the competent body judges. -/
def danger2023 : Exception Local Answer :=
  { name := "threat"
    summary := "The requirements met, and a report that the person may be a threat."
    basis := [refusal2023, empowered2023]
    applies := fun _ l =>
      !l.citizen && !l.agreement && 3 ≤ l.yearsExperience && 18 ≤ l.age && l.meetsIncome &&
        !l.unmet && 3 ≤ l.monthsRemote && l.threat
    outcome := fun _ l =>
      .determined
        { mayApply := .determined true [qualified]
          income := .undetermined [instructions]
          granted :=
            if l.inSpain then .undetermined [judgment, instructions]
            else .undetermined [judgment, visa, instructions] }
        [qualified, refusal2023] }

/-- 2022: an applicant in Spain regularly applies for the authorisation, which the Act grants on
the requirements, and by silence. -/
def authorisation2022 : Exception Local Answer :=
  { name := "authorisation"
    summary := "The requirements met, in Spain regularly: the authorisation."
    basis := [qualified, regular, besides, general2022, silence2022, empowered2022]
    applies := fun _ l =>
      !l.citizen && !l.beneficiary && 3 ≤ l.yearsExperience && 18 ≤ l.age && l.meetsIncome &&
        !l.unmet && 3 ≤ l.monthsRemote && l.inSpain
    outcome := fun _ _ =>
      .determined
        { mayApply := .determined true [qualified]
          income := .undetermined [instructions]
          granted := .undetermined [instructions] }
        [qualified, regular, besides, silence2022] }

/-- 2023: the authorisation, where no report says the person may be a threat. -/
def authorisation2023 : Exception Local Answer :=
  { name := "authorisation"
    summary := "The requirements met, no report of a threat, in Spain regularly: the \
      authorisation."
    basis := [qualified, regular, besides, general2023, silence2023, empowered2023]
    applies := fun _ l =>
      !l.citizen && !l.agreement && 3 ≤ l.yearsExperience && 18 ≤ l.age && l.meetsIncome &&
        !l.unmet && 3 ≤ l.monthsRemote && !l.threat && l.inSpain
    outcome := fun _ _ =>
      .determined
        { mayApply := .determined true [qualified]
          income := .undetermined [instructions]
          granted := .undetermined [instructions] }
        [qualified, regular, besides, silence2023] }

/-- From 23 December 2022 to 9 May 2023. -/
def from2022 : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 12, day := 23 },
                 stop := some { year := 2023, month := 5, day := 9 } }
    general :=
      { name := "visa"
        summary := "An applicant abroad who meets the requirements, applying for the visa."
        basis := [teleworkers2022, qualified, besides, general2022, abroad, issued, supplied,
          empowered2022, thresholds2022]
        outcome := fun _ _ =>
          .determined
            { mayApply := .determined true [qualified]
              income := .undetermined [instructions]
              granted := .undetermined [visa, instructions] }
            [teleworkers2022, qualified, abroad] }
    exceptions := [citizen2022, beneficiary2022, noRoute2022, standing2022, minor2022, income2022,
      unmet2022, short2022, authorisation2022] }

/-- From 10 May 2023. -/
def from2023 : Rule Local Answer :=
  { inForce := { start := { year := 2023, month := 5, day := 10 } }
    general :=
      { name := "visa"
        summary := "An applicant abroad who meets the requirements, applying for the visa."
        basis := [teleworkers2023, qualified, besides, general2023, abroad, issued, supplied,
          empowered2023, thresholds2023]
        outcome := fun _ _ =>
          .determined
            { mayApply := .determined true [qualified]
              income := .undetermined [instructions]
              granted := .undetermined [visa, instructions] }
            [teleworkers2023, qualified, abroad] }
    exceptions := [citizen2023, agreement2023, noRoute2023, standing2023, minor2023, income2023,
      unmet2023, short2023, danger2023, authorisation2023] }

/-- Spain's remote-work-visa cell. The standard applicant is taken to be abroad, with the
requirements the topic's facts do not give met, and no report of a threat. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 2022, month := 12, day := 23 } }
    Local := Local
    fromStandard := fun f _ =>
      { age := f.age, monthsRemote := f.monthsRemote, yearsExperience := f.yearsExperience
        hasDegree := f.hasDegree, meetsIncome := f.meetsIncome, training := false
        inSpain := false, unmet := false, threat := false, citizen := false, beneficiary := false
        agreement := false }
    versions := [from2022, from2023] }

end OWL.World.ES.Cells.MobilityDigitalNomadVisa
