import OWL.Topics.Labor.PensionAge.V1

/-!
# Cuba's pension age: local facts

The topic's two facts, the date of birth and the age from which the person has paid in, and the
facts on which exceptions turn: the kind of work, such as heavy work, which the law calls Category
II, a standing that takes the person, or may take the person, out of the common rules of the general
scheme, and work linked directly to farm production.
-/

namespace OWL.World.CU.Cells.LaborPensionAge

open OWL

/-- How the person stands towards the general scheme of social security. A person has one of
these. -/
inductive Standing where
  /-- A worker of the general scheme, as the standard person. -/
  | common
  /-- A member of an agricultural cooperative, a Cooperativa de Producción Agropecuaria. -/
  | cooperativeMember
  /-- Such a member who brought land to the cooperative and joined it before 1 August 1988. -/
  | cooperativeFounder
  /-- Such a member who brought no land, joined the cooperative before 1 August 1988 at 45 years of
  age or more, a woman, or 50 or more, a man, and was then fit to work. -/
  | cooperativeElder
  /-- A holder of land in usufruct to grow tobacco, coffee or cocoa, or a relative who works it and
  is entered with the holder. Until 30 September 2012 the age that the cell gives is for a person
  who has contributed to the scheme for the least time that it asks. -/
  | tobaccoHolder
  /-- The same for land in usufruct for other crops or activities. -/
  | landHolder
  /-- A creator of plastic or applied arts who is in the special scheme of those creators or, from 4
  February 2010, in that of creators and artists. Until 3 February 2010 the age that the cell gives
  is for a person who has contributed to the scheme for the least time that it asks. -/
  | plasticArtist
  /-- A creator of music, literature or audiovisual works who is in the special scheme of creators
  and artists. A salaried artist of the general scheme is `common`. -/
  | artist
  /-- An artist or a member of the support staff who is not a creator nor a salaried worker, and
  whom an authorised entity represents, as article 1 b) of Decreto-Ley 312/2013 says. -/
  | performer
  /-- A self-employed worker, a «trabajador por cuenta propia» who is in the special scheme. -/
  | selfEmployed
  /-- A member of a non-agricultural cooperative. -/
  | cooperativePartner
  /-- A partner of a private micro, small or medium-sized company. -/
  | companyPartner
  /-- A partner of a private company with more than one hundred workers. -/
  | largePartner
  /-- The holder of a local development project. -/
  | projectHolder
  /-- A seafarer whom the company Selecmar contracts to a foreign shipowner under a contract of
  services. -/
  | seafarer
  /-- A member of a basic unit of cooperative production, a Unidad Básica de Producción
  Cooperativa. -/
  | unitMember
  /-- Another producer of the farming and forestry sector whom article 1 of Decreto-Ley 80/2023
  names and who is not a member, a founder or a holder above: an owner of land, a relative who works
  it, a producer without land, a member of a cooperative of credit and services in collective tasks,
  a hired farm worker or a manager of farm labour. A hired worker whom the general scheme protects
  is `common`. -/
  | farmProducer
  /-- A member of a cooperative or of a basic unit of production, or a holder of land, whose pension
  file was being dealt with when Decreto-Ley 80/2023 came into force, on 3 December 2024. -/
  | farmFile
  /-- A creator in social communication, a «creativo en la esfera de la comunicación social», who is
  a member of the Asociación Cubana de Comunicadores Sociales. -/
  | communicator
  /-- A Cuban who lives in Cuba and is appointed to represent a foreign commercial office there, in
  the special scheme. Who the general scheme protects is `common`. The age that the cell gives is
  for a person who has paid in to the scheme for the least time that it asks. -/
  | representative
  /-- A worker who lives in Cuba and contracts individually to work abroad, in the special scheme.
  Who the general scheme protects is `common`. -/
  | contractor
  /-- A member of the military, a «militar» of the Fuerzas Armadas Revolucionarias, whose career is
  active service without a break, and who leaves it by choice or with twenty-five years of it. -/
  | military
  /-- A member of the military whom the service discharges for reasons beyond their will, by its
  regulation. `careerStart` is then the age at which the active service started. -/
  | militaryDischarged
  /-- Such a person who leaves while serving as a pilot or in the crew of a submarine, or who had
  twenty years there and was moved for age or health. -/
  | militaryPilot
  /-- A member of the military with work as a civilian in the career, who has from fifteen to
  twenty-four years of active service when the career reaches thirty, and leaves by choice. -/
  | militaryCombined
  /-- A «combatiente», who serves in the Ministry of the Interior, whose career is active service
  without a break. -/
  | interior
  /-- Such a person whose service ends for a cause of article 16, item 2, of Decreto-Ley 40/2021:
  health, fewer posts, lack of ability or the needs of the service. `careerStart` is then the age at
  which the active service started. -/
  | interiorDischarged
  /-- A «combatiente» with work as a civilian in the career, who has from fifteen to twenty-four
  years of active service when the career reaches thirty, and does not leave for those causes. -/
  | interiorCombined
  /-- An athlete, an «atleta activo categorizado», with the years as one that article 5 of
  Decreto-Ley 27/2020 asks for the sport. An athlete with fewer is `common`. -/
  | athlete
  /-- A combatant of the Guerra de Liberación or of the Lucha Clandestina, before 1959. -/
  | warCombatant
  /-- A person in a special scheme that has no value here and whose legislation the text mirror
  does not hold, if there is one. -/
  | specialScheme
  /-- A person insured under the Ley No. 1165 of 1964, on professionals, which the Ley No. 105
  keeps in force. -/
  | insuredProfessional
  /-- A person whose file for a pension by age was open and being dealt with when the Ley No. 105
  came into force, on 22 January 2009, begun under the general law before it, the Ley No. 24 of
  1979. -/
  | pendingFile
  /-- A worker who is not Cuban, in a diplomatic or consular mission, an international body or a
  foreign company in Cuba, or sent to work abroad. -/
  | foreignerInMission
  /-- A foreigner or a person without citizenship who is not a permanent resident and works in
  Cuba, with or without a work permit. -/
  | notPermanentResident
  deriving DecidableEq, Repr

/-- The kind of work of the whole career, as the law's requirements sort it. The last four are the
activities for which article 71 of Decreto-Ley 270/2010, and then article 77 of Decreto-Ley
312/2013, give a pension by years of service, grouped as articles 72 and 78 group them. -/
inductive Work where
  /-- Category I, work in normal conditions, and any work the others do not name. -/
  | normal
  /-- Category II, «en que el gasto de energías físicas, mentales, o ambas» wears the body, for the
  share of the years of service that the law asks. -/
  | heavy
  /-- A dancer of the kind called figurante: fifteen years. -/
  | figurant
  /-- A dancer, mime, acrobat, trapeze artist, juggler, tightrope walker, tamer of wild animals or
  player of a wind instrument: twenty years. -/
  | dancer
  /-- A clown, sports commentator, entertainer, announcer, singer, improvising poet or
  percussionist: twenty-five years. -/
  | vocalist
  /-- An actor: thirty years. -/
  | actor
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The person's date of birth. Articles 26 and 29 of Decreto 283/2009 set the age and the years
  of service by the year of birth. -/
  born : Date
  /-- The age from which the person has paid in without a break. The years of service are the years
  since then. -/
  careerStart : Nat
  /-- The kind of work. -/
  work : Work
  /-- How the person stands towards the general scheme. -/
  standing : Standing
  /-- Whether the person is linked directly to farm production. For such a producer, article 14 of
  Decreto-Ley 80/2023 counts nine months of contribution as a year of service. -/
  fieldwork : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.LaborPensionAge
