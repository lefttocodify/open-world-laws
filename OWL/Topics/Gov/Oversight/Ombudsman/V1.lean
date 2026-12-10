import OWL.Core

/-!
# Ombudsman, version 1

The topic `gov.oversight.ombudsman`.

- Question: is there an ombudsman or an equivalent office, and how is the holder chosen?
- Standard facts: none, `NoFacts`. The office is one set up by law to receive complaints from the
  public about this tier's administration as a whole, to investigate them and to report, without
  the power to decide the matter itself, under whatever name, such as public defender or
  parliamentary commissioner. Where a board holds the office, the holder is the board's head.
- Answer: Core's `Appointment` for the holder: who may put a name forward, who appoints, who must
  confirm, the tenure, and the ways to remove the holder.
- Silence: where no law sets up the office, the whole answer is `noRule`, resting on the searches
  made: the office does not exist, and nothing exists in its place that the text sets up instead.
  Where the text sets up the office and says nothing on removal, `remove` is `noRule`.
- Checklist: none.

Tested against four kinds of state. A presidential republic with no ombudsman for the national
administration answers `noRule`. A parliamentary monarchy whose ombudsman is elected by both
chambers by three fifths, for five years, answers with two votes. A one-party state with no office
of that kind, where complaints go to offices of the administration itself, answers `noRule`, since
an office inside the administration is not one that answers this question. A federation answers
per tier: the federal ombudsman for the federal administration, and each state's for its own.

Left out of version 1: ombudsmen for one field, such as children's rights or data protection;
deputies; and the office's powers and its duty to report.
-/

namespace OWL.Topics.Gov.Oversight.Ombudsman.V1

open OWL

/-- How the ombudsman is chosen, serves and leaves: Core's appointment. -/
abbrev Answer := Appointment

/-- The topic `gov.oversight.ombudsman`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.oversight.ombudsman"
    version := 1
    title := "Ombudsman"
    question := "Is there an ombudsman or an equivalent office, and how is the holder chosen?"
    silence := "No law that sets up the office is noRule, resting on the searches made. Removal \
      the text says nothing on is noRule."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Oversight.Ombudsman.V1
