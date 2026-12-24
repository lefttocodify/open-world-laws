import OWL.Topics.Labor.PensionAge.V1

/-!
# Cuba's pension age: local facts

The topic's two facts, the date of birth and the age from which the person has paid in, and the
facts on which exceptions turn: the kind of work, such as heavy work, which the law calls Category
II, and a standing that takes the person, or may take the person, out of the common rules of the
general scheme.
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
  /-- A holder of land in usufruct, or a relative who works it and is entered with the holder. -/
  | landHolder
  /-- A creator, an artist or a member of their support staff who is in the special scheme of
  artists. A salaried artist of the general scheme is `common`. -/
  | artist
  /-- A person whom another special scheme protects, set up by legislation of its own, such as the
  military or the self-employed. -/
  | specialScheme
  /-- A person insured under the Ley No. 1165 of 1964, on professionals, which the Ley No. 105
  keeps in force. -/
  | insuredProfessional
  /-- A person whose pension file was open and being dealt with when the Ley No. 105 came into
  force. -/
  | pendingFile
  /-- A worker who is not Cuban, in a diplomatic or consular mission, an international body or a
  foreign company in Cuba, or sent to work abroad. -/
  | foreignerInMission
  /-- A foreigner or a person without citizenship who is not a permanent resident and works in
  Cuba, with or without a work permit. -/
  | notPermanentResident
  deriving DecidableEq, Repr

/-- The kind of work of the whole career, as the law's requirements sort it. The last four are the
activities for which article 77 of Decreto-Ley 312/2013 gives a pension by seniority, grouped as
article 78 groups them by years of service. -/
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
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.LaborPensionAge
