import OWL.Topics.Mobility.DigitalNomadVisa.V1

/-!
# Spain's remote work visa: local facts

The facts of the standard question, and four more: whether the applicant graduated from
vocational training or a business school, whether they are in Spain regularly and apply for the
authorisation rather than the visa, whether they fail a requirement that the topic's facts do not
give, and whether a report says that they may be a threat.
-/

namespace OWL.World.ES.Cells.MobilityDigitalNomadVisa

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The applicant's age in years. -/
  age : Nat
  /-- The months the applicant has worked remotely for employers or clients outside Spain. -/
  monthsRemote : Nat
  /-- The applicant's years of professional experience. -/
  yearsExperience : Nat
  /-- Whether the applicant has a university degree. -/
  hasDegree : Bool
  /-- Whether the applicant's income meets the minimum. -/
  meetsIncome : Bool
  /-- Whether the applicant graduated from vocational training or a business school. -/
  training : Bool
  /-- Whether the applicant is in Spain regularly and applies for the authorisation of article
  74 quinquies, rather than for the visa of article 74 quater. -/
  inSpain : Bool
  /-- Whether the applicant fails a requirement of article 62.3 a), c), d) or e) or of article
  74 ter a): being in Spain irregularly, a criminal record, being listed as one to refuse, no
  health insurance, or a company without a year of real and continuous activity. -/
  unmet : Bool
  /-- Whether a report of the police, the Centro Nacional de Inteligencia or the Departamento de
  Seguridad Nacional says that the applicant may be a threat to public order, public security,
  public health or national security. -/
  threat : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.MobilityDigitalNomadVisa
