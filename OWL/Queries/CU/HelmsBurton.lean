import OWL.Core
import OWL.World.CU.Cells.CivicCandidacyIndependent.Encoding
import OWL.World.CU.Cells.GovConstitutionAmendment.Encoding
import OWL.World.CU.Cells.GovElectionsElectoralSystem.Encoding
import OWL.World.CU.Cells.GovElectionsManagementBody.Encoding
import OWL.World.CU.Cells.GovHeadOfStateSelection.Encoding
import OWL.World.CU.Cells.GovJudiciaryApexCourt.Encoding
import OWL.World.CU.Cells.GovPartiesPluralism.Encoding
import OWL.World.CU.Cells.GovPowersJudicialReview.Encoding

/-!
# Cuba and the Helms-Burton Act: minimal Cuban statutory changes

This query evaluates Cuba's live encoded cells in `OWL/World/CU/` on a reference date and checks
them against the statutory criteria of the Cuban Liberty and Democratic Solidarity (LIBERTAD) Act
of 1996 (Helms-Burton Act, Pub. L. 104-114, 22 U.S.C. §§ 6064–6066) for:

- suspending the U.S. economic embargo upon determination of a "transition government"
  (22 U.S.C. §§ 6064(a), 6065(a)); and
- terminating the U.S. economic embargo upon determination of a "democratically elected
  government" (22 U.S.C. §§ 6064(c), 6066, incorporating § 6065(a)).

Because `OWL/World/US/` is not yet opened in this repository and the 43 launch topics do not cover
every domain named in §§ 6065–6066, the query separates three layers explicitly:

1. **Encoded Cuban statutory conflicts**: four statutory obstacles directly witnessed by evaluating
   Cuba's live cells (`gov.parties.pluralism`, `gov.constitution.amendment`,
   `civic.candidacy.independent`, `gov.elections.electoral-system`,
   `gov.elections.management-body`, `gov.head-of-state.selection`, `gov.judiciary.apex-court`, and
   `gov.powers.judicial-review`).
2. **Uncovered Cuban statutory gaps (`Blocker.gap`)**: five Cuban statutory domains required by
   §§ 6065(a) and 6066 that lie outside the 43 launch topics (dissolution of MININT State Security,
   CDRs, and Rapid Response Brigades; independent trade unions and associations; equal media access
   and broadcasts; international election observation; and market-economy / post-1959 U.S. property
   restitution or compensation rules).
3. **Non-statutory and U.S.-side conditions (`Blocker.fact` and `Blocker.human`)**: factual Cuban
   actions (releasing political prisoners and allowing prison inspections, exclusion of Fidel and
   Raúl Castro, assistance assurances, demonstrated human-rights respect) and the U.S. President's
   statutory determination to Congress under 22 U.S.C. § 6064(a)/(c)—as well as the independent
   U.S.-side path of Congressional repeal of Pub. L. 104-114, which requires zero Cuban law
   changes.

This file describes only what the written texts state and proves what follows from this model. It
is not legal advice and takes no view on policy or enforcement.
-/

namespace OWL.Queries.CU.HelmsBurton

open OWL

/-- The evaluation date for inspecting Cuba's live encoded cells. -/
def referenceDate : Date := { year := 2026, month := 12, day := 27 }

/-! ## Live evaluation of Cuba's encoded cells -/

/-- Whether Cuba's live `gov.parties.pluralism` cell allows multiple independent parties on `d`. -/
def livePluralismAllowsSeveral (d : Date) : Bool :=
  match (OWL.World.CU.Cells.GovPartiesPluralism.cell.standard d).2.value? with
  | some ans => ans.effective.value? == some .several
  | none => false

/-- Local facts testing an amendment touching Constitution Art. 229's irrevocable clauses. -/
def unamendableQuery : OWL.World.CU.Cells.GovConstitutionAmendment.Local :=
  { referendumMatter := false
    unamendable := true
    exceptional := false
    rejectedBefore := false
    rulesOf1996 := false }

/-- Whether Cuba's live `gov.constitution.amendment` cell provides a determined amendment procedure
for the clauses declared irrevocable by Constitution Art. 229 (including Art. 4's socialist
system). -/
def liveConstAllowsIrrevocableReform (d : Date) : Bool :=
  (OWL.World.CU.Cells.GovConstitutionAmendment.cell.fire d unamendableQuery).2.isDetermined

/-- Whether a vetting body in `civic.candidacy.independent` is the Comisión de Candidaturas
Nacional exercising judgment vetting. -/
def isCandidatureCommissionVetting :
    OWL.Topics.Civic.Candidacy.Independent.V1.Vetting → Bool
  | .judgment (.other "Comisión de Candidaturas Nacional") => true
  | _ => false

/-- Whether Cuba's live electoral and candidacy cells provide a determined competitive multi-party
electoral system without mass-organization candidature vetting on `d`. -/
def liveElectionsAreCompetitive (d : Date) : Bool :=
  let sysOk :=
    match (OWL.World.CU.Cells.GovElectionsElectoralSystem.cell.standard d).2.value? with
    | some ans => ans.parts.isDetermined
    | none => false
  let candOk :=
    match (OWL.World.CU.Cells.CivicCandidacyIndependent.cell.standard d).2.value? with
    | some ans =>
      match ans.lowerChamber.value? with
      | some (.independent _ _ vetting) =>
        match vetting.value? with
        | some bodies => !bodies.any isCandidatureCommissionVetting
        | none => false
      | _ => false
    | none => false
  sysOk && candOk

/-- Whether an appointment route gives sole nomination power to the head of state. -/
def isHeadOfStateSoleNomination (r : Route) : Bool :=
  match r.appointment.nominate.value? with
  | some (.only [.actor .headOfState] _ _) => true
  | _ => false

/-- Whether Cuba's live judicial cells establish determined judicial review of laws and an apex
court free of sole head-of-state nomination on `d`. -/
def liveJudiciaryIsIndependent (d : Date) : Bool :=
  let reviewOk :=
    (OWL.World.CU.Cells.GovPowersJudicialReview.cell.standard d).2.isDetermined
  let apexOk :=
    match (OWL.World.CU.Cells.GovJudiciaryApexCourt.cell.standard d).2.value? with
    | some ans =>
      match ans.routes.value? with
      | some routes => !routes.any isHeadOfStateSoleNomination
      | none => false
    | none => false
  reviewOk && apexOk

/-- On `referenceDate`, Cuba's party pluralism cell yields a single party (Constitution Art. 5),
failing the multi-party requirement of 22 U.S.C. §§ 6065(a)(1), 6065(a)(4)(B), and 6066(1). -/
theorem cu_live_pluralism_is_single_party :
    (OWL.World.CU.Cells.GovPartiesPluralism.cell.standard referenceDate).1 = "partido" ∧
    livePluralismAllowsSeveral referenceDate = false := by
  decide +kernel

/-- On `referenceDate`, Cuba's constitutional amendment cell blocks reforms touching Art. 229's
irrevocable socialist-system clause (Art. 4). -/
theorem cu_live_constitution_blocks_art229_reform :
    (OWL.World.CU.Cells.GovConstitutionAmendment.cell.fire referenceDate unamendableQuery).1 =
      "unamendable" ∧
    liveConstAllowsIrrevocableReform referenceDate = false := by
  decide +kernel

/-- On `referenceDate`, Cuba's electoral system and candidacy cells show a non-competitive
equal-candidates-to-seats rule (Ley 127/2019 Art. 192) and judgment vetting by the Comisión de
Candidaturas Nacional (composed of six mass organizations including the CDRs, Art. 153). -/
theorem cu_live_elections_not_competitive_multiparty :
    (OWL.World.CU.Cells.GovElectionsElectoralSystem.cell.standard referenceDate).1 =
      "asamblea-nacional" ∧
    (OWL.World.CU.Cells.CivicCandidacyIndependent.cell.standard referenceDate).1 =
      "municipal-nomination" ∧
    liveElectionsAreCompetitive referenceDate = false := by
  decide +kernel

/-- On `referenceDate`, Cuba's head-of-state selection cell selects the President indirectly via
the National Assembly on the nomination of the Comisión de Candidaturas Nacional, and the
Consejo Electoral Nacional's president is proposed solely by the President of the Republic. -/
theorem cu_live_head_of_state_and_emb_structure :
    (OWL.World.CU.Cells.GovHeadOfStateSelection.cell.standard referenceDate).1 =
      "assembly-election" ∧
    (OWL.World.CU.Cells.GovElectionsManagementBody.cell.standard referenceDate).1 =
      "national-council" := by
  decide +kernel

/-- On `referenceDate`, Cuba's judicial-review cell leaves courts' power to disapply laws
undetermined (Constitution Art. 108 e), Ley 140/2021 Art. 13.1 a), Ley 153/2022 Art. 6 b)), and
the apex court's president is proposed solely by the President of the Republic. -/
theorem cu_live_judiciary_not_structurally_independent :
    (OWL.World.CU.Cells.GovPowersJudicialReview.cell.standard referenceDate).1 =
      "courts-and-laws-since-amparo" ∧
    (OWL.World.CU.Cells.GovJudiciaryApexCourt.cell.standard referenceDate).1 =
      "elected-by-assembly" ∧
    liveJudiciaryIsIndependent referenceDate = false := by
  decide +kernel

/-! ## Statutory model of Cuban law changes required by 22 U.S.C. §§ 6065–6066 -/

/-- The distinct Cuban statutory reforms corresponding to the requirements of 22 U.S.C.
§§ 6065(a) and 6066. The first four correspond directly to live conflicts in `OWL/World/CU/Cells/`;
the remaining five correspond to Cuban statutory domains outside the 43 OWL launch topics. -/
inductive CubanLawChange where
  /-- Repeal or amend Constitution of 2019 Art. 5 (sole leading party, PCC) so all political
  activity and multiple independent political parties are legal (§§ 6065(a)(1), 6065(a)(4)(B),
  6066(1)(B)(i); witnessed by `CU:gov.parties.pluralism`). -/
  | repealConstArt5SingleParty
  /-- Reform Ley 127/2019 (Arts. 153, 166, 177, 183, 191, 192, 208) and Constitution Art. 210 to
  remove mass-organization/CDR candidature commissions and the single-slate cap and enable
  competitive multi-party elections and independent election management (§§ 6065(a)(4), 6066(1);
  witnessed by `CU:gov.elections.electoral-system`, `CU:civic.candidacy.independent`,
  `CU:gov.elections.management-body`, `CU:gov.head-of-state.selection`). -/
  | reformElectoralLaw127
  /-- Reform Constitution Arts. 108 e), 109 f)/h), 128 f), 149, 155, Ley 140/2021, and
  Ley 153/2022 Art. 6 b) to establish an independent judiciary and constitutional review
  (§§ 6065(a)(6)(A), 6066(5); witnessed by `CU:gov.judiciary.apex-court`,
  `CU:gov.powers.judicial-review`). -/
  | reformJudiciaryAndReview
  /-- Repeal or amend Constitution of 2019 Art. 229 and Art. 4 (irrevocability of the socialist
  system) to permit constitutional guarantees of regular free elections, civil liberties, and a
  market-oriented property regime (§§ 6066(3), 6066(4); witnessed by
  `CU:gov.constitution.amendment`). -/
  | repealConstArt229AndArt4
  /-- Enact statutory dissolution of the Department of State Security in MININT, the Committees for
  the Defense of the Revolution (CDRs), and the Rapid Response Brigades (§ 6065(a)(3); `gap`
  outside launch topics, though CDRs' electoral role is cited in Ley 127/2019 Art. 153). -/
  | dissolveStateSecurityAndCDRs
  /-- Reform Ley 54/1985 (Associations) and the Labor Code to permit independent trade unions
  under ILO Conventions 87 and 98 and free social, economic, and political associations
  (§ 6065(a)(6)(C); `gap` outside launch topics). -/
  | reformAssociationsAndLaborLaw
  /-- Reform media and telecommunications statutes to guarantee full, equal media access for
  parties and candidates and end interference with Radio/TV Martí (§§ 6065(a)(4)(B), 6065(a)(5),
  6066(1)(B)(ii); `gap` outside launch topics). -/
  | reformMediaAndTelecomLaw
  /-- Authorize supervision of elections by internationally recognized observers such as the OAS
  and UN (§§ 6065(a)(4)(C), 6066(1)(A); `gap` outside launch topics). -/
  | enableInternationalObservers
  /-- Reform Constitution Title II economic provisions and property/expropriation law to move to a
  market-oriented economic system and return or compensate post-1959 expropriated U.S. property
  (§§ 6066(3), 6066(6); `gap` outside launch topics). -/
  | reformEconomicAndPropertyLaw
  deriving DecidableEq, Repr

/-- Whether every element of a list appears at most once. -/
def allDistinct {α : Type} [DecidableEq α] : List α → Bool
  | [] => true
  | x :: xs => !xs.contains x && allDistinct xs

/-- The four Cuban statutory changes directly witnessed by Cuba's live encoded OWL cells. -/
def encodedMinimalSet : List CubanLawChange :=
  [.repealConstArt5SingleParty,
   .reformElectoralLaw127,
   .reformJudiciaryAndReview,
   .repealConstArt229AndArt4]

/-- The seven Cuban statutory changes required for a "transition government" under 22 U.S.C.
§ 6065(a) (prerequisite for embargo suspension under § 6064(a)). Note that § 6065(a) does not yet
mandate the constitutional market-economy and property-restitution reforms of § 6066(3), (4), and
(6) (those appear as additional evaluation factors in § 6065(b) and become mandatory in § 6066). -/
def transitionMinimalSet : List CubanLawChange :=
  [.repealConstArt5SingleParty,
   .reformElectoralLaw127,
   .reformJudiciaryAndReview,
   .dissolveStateSecurityAndCDRs,
   .reformAssociationsAndLaborLaw,
   .reformMediaAndTelecomLaw,
   .enableInternationalObservers]

/-- The nine Cuban statutory changes required for a "democratically elected government" under
22 U.S.C. § 6066 (incorporating § 6065(a), prerequisite for full embargo termination under
§ 6064(c)). -/
def terminationMinimalSet : List CubanLawChange :=
  [.repealConstArt5SingleParty,
   .reformElectoralLaw127,
   .reformJudiciaryAndReview,
   .repealConstArt229AndArt4,
   .dissolveStateSecurityAndCDRs,
   .reformAssociationsAndLaborLaw,
   .reformMediaAndTelecomLaw,
   .enableInternationalObservers,
   .reformEconomicAndPropertyLaw]

/-- Whether `changes` clears all four Cuban statutory conflicts directly witnessed by Cuba's live
encoded cells on `d`. -/
def satisfiesEncodedStatutory (d : Date) (changes : List CubanLawChange) : Bool :=
  (livePluralismAllowsSeveral d || changes.contains .repealConstArt5SingleParty) &&
  (liveElectionsAreCompetitive d || changes.contains .reformElectoralLaw127) &&
  (liveJudiciaryIsIndependent d || changes.contains .reformJudiciaryAndReview) &&
  (liveConstAllowsIrrevocableReform d || changes.contains .repealConstArt229AndArt4)

/-- Whether `changes` clears all Cuban statutory requirements of 22 U.S.C. § 6065(a) (transition
government) on `d`, combining live cell evaluations with the uncovered Cuban statutory domains. -/
def satisfiesTransitionStatutory (d : Date) (changes : List CubanLawChange) : Bool :=
  (livePluralismAllowsSeveral d || changes.contains .repealConstArt5SingleParty) &&
  (liveElectionsAreCompetitive d || changes.contains .reformElectoralLaw127) &&
  (liveJudiciaryIsIndependent d || changes.contains .reformJudiciaryAndReview) &&
  changes.contains .dissolveStateSecurityAndCDRs &&
  changes.contains .reformAssociationsAndLaborLaw &&
  changes.contains .reformMediaAndTelecomLaw &&
  changes.contains .enableInternationalObservers

/-- Whether `changes` clears all Cuban statutory requirements of 22 U.S.C. §§ 6065(a) and 6066
(democratically elected government, for full termination under § 6064(c)) on `d`. -/
def satisfiesTerminationStatutory (d : Date) (changes : List CubanLawChange) : Bool :=
  satisfiesTransitionStatutory d changes &&
  (liveConstAllowsIrrevocableReform d || changes.contains .repealConstArt229AndArt4) &&
  changes.contains .reformEconomicAndPropertyLaw

/-! ## Combinatorial minimality lemmas -/

/-- Removing one member of a list reduces its length by one. -/
private theorem length_erase_of_mem {α : Type} [DecidableEq α] {x : α} {l : List α}
    (h : x ∈ l) : (l.erase x).length + 1 = l.length := by
  induction l with
  | nil => cases h
  | cons y ys ih =>
    simp [List.erase_cons]
    split
    · omega
    · cases h with
      | head => contradiction
      | tail _ hmem =>
        obtain hlen := ih hmem
        simp
        omega

/-- Erasing a distinct element preserves membership. -/
private theorem mem_erase_of_ne {α : Type} [DecidableEq α] {x y : α} {l : List α}
    (hne : x ≠ y) (hmem : x ∈ l) : x ∈ l.erase y := by
  induction l with
  | nil => cases hmem
  | cons z zs ih =>
    simp [List.erase_cons]
    split
    · cases hmem with
      | head => contradiction
      | tail _ htail => exact htail
    · cases hmem with
      | head => left
      | tail _ htail => right; exact ih htail

/-- Any list containing every element of a duplicate-free list `req` has length at least
`req.length`. -/
theorem length_ge_of_covers {α : Type} [DecidableEq α] :
    ∀ (req target : List α),
      allDistinct req = true →
      (∀ x, x ∈ req → x ∈ target) →
      req.length ≤ target.length
  | [], _, _, _ => by simp
  | x :: xs, target, hdist, hcov => by
    simp [allDistinct] at hdist
    rcases hdist with ⟨hnotmem, hdistxs⟩
    obtain hx := hcov x (by simp)
    obtain hlen := length_erase_of_mem hx
    obtain hsub := length_ge_of_covers xs (target.erase x) hdistxs (by
      intro y hy
      apply mem_erase_of_ne
      · intro hyx
        subst hyx
        exact hnotmem hy
      · exact hcov y (by simp [hy]))
    simp
    omega

/-! ## Minimality theorems over Cuba's live cells on `referenceDate` -/

/-- Exact characterization for the four encoded Cuban statutory conflicts on `referenceDate`: a
change set clears them if and only if it contains every element of `encodedMinimalSet`. -/
theorem encoded_statutory_iff (changes : List CubanLawChange) :
    satisfiesEncodedStatutory referenceDate changes = true ↔
      ∀ c, c ∈ encodedMinimalSet → c ∈ changes := by
  unfold satisfiesEncodedStatutory
  rw [cu_live_pluralism_is_single_party.2,
      cu_live_elections_not_competitive_multiparty.2.2,
      cu_live_judiciary_not_structurally_independent.2.2,
      cu_live_constitution_blocks_art229_reform.2]
  constructor
  · intro h c hc
    simp [encodedMinimalSet] at hc
    simp at h
    rcases h with ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩
    rcases hc with rfl | rfl | rfl | rfl <;> assumption
  · intro h
    simp [encodedMinimalSet] at h
    simp [h]

/-- `encodedMinimalSet` (size 4) clears all four encoded Cuban statutory conflicts, no proper
subset obtained by dropping any element does, and every satisfying set has size at least 4. -/
theorem encoded_minimal_set_is_minimum :
    satisfiesEncodedStatutory referenceDate encodedMinimalSet = true ∧
    encodedMinimalSet.length = 4 ∧
    (∀ c, c ∈ encodedMinimalSet →
      satisfiesEncodedStatutory referenceDate (encodedMinimalSet.erase c) = false) ∧
    (∀ changes, satisfiesEncodedStatutory referenceDate changes = true →
      4 ≤ changes.length) := by
  constructor
  · decide +kernel
  · constructor
    · rfl
    · constructor
      · decide +kernel
      · intro changes hsat
        exact length_ge_of_covers encodedMinimalSet changes (by decide)
          ((encoded_statutory_iff changes).mp hsat)

/-- Exact characterization for the seven Cuban statutory changes required for a transition
government under 22 U.S.C. § 6065(a) on `referenceDate`. -/
theorem transition_statutory_iff (changes : List CubanLawChange) :
    satisfiesTransitionStatutory referenceDate changes = true ↔
      ∀ c, c ∈ transitionMinimalSet → c ∈ changes := by
  unfold satisfiesTransitionStatutory
  rw [cu_live_pluralism_is_single_party.2,
      cu_live_elections_not_competitive_multiparty.2.2,
      cu_live_judiciary_not_structurally_independent.2.2]
  constructor
  · intro h c hc
    simp [transitionMinimalSet] at hc
    simp at h
    rcases h with ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩
    rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  · intro h
    simp [transitionMinimalSet] at h
    simp [h]

/-- `transitionMinimalSet` (size 7) is the unique minimum-cardinality set of Cuban statutory
changes clearing 22 U.S.C. § 6065(a) on `referenceDate`: dropping any element fails, and every
satisfying set has length at least 7. -/
theorem transition_minimal_set_is_minimum :
    satisfiesTransitionStatutory referenceDate transitionMinimalSet = true ∧
    transitionMinimalSet.length = 7 ∧
    (∀ c, c ∈ transitionMinimalSet →
      satisfiesTransitionStatutory referenceDate (transitionMinimalSet.erase c) = false) ∧
    (∀ changes, satisfiesTransitionStatutory referenceDate changes = true →
      7 ≤ changes.length) := by
  constructor
  · decide +kernel
  · constructor
    · rfl
    · constructor
      · decide +kernel
      · intro changes hsat
        exact length_ge_of_covers transitionMinimalSet changes (by decide)
          ((transition_statutory_iff changes).mp hsat)

/-- Exact characterization for the nine Cuban statutory changes required for full embargo
termination (democratically elected government, 22 U.S.C. §§ 6065(a) & 6066) on `referenceDate`.
-/
theorem termination_statutory_iff (changes : List CubanLawChange) :
    satisfiesTerminationStatutory referenceDate changes = true ↔
      ∀ c, c ∈ terminationMinimalSet → c ∈ changes := by
  unfold satisfiesTerminationStatutory satisfiesTransitionStatutory
  rw [cu_live_pluralism_is_single_party.2,
      cu_live_elections_not_competitive_multiparty.2.2,
      cu_live_judiciary_not_structurally_independent.2.2,
      cu_live_constitution_blocks_art229_reform.2]
  constructor
  · intro h c hc
    simp [terminationMinimalSet] at hc
    simp at h
    rcases h with ⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩
    rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  · intro h
    simp [terminationMinimalSet] at h
    simp [h]

/-- `terminationMinimalSet` (size 9) is the unique minimum-cardinality set of Cuban statutory
changes clearing 22 U.S.C. §§ 6065(a) and 6066 on `referenceDate`: dropping any element fails,
and every satisfying set has length at least 9. -/
theorem termination_minimal_set_is_minimum :
    satisfiesTerminationStatutory referenceDate terminationMinimalSet = true ∧
    terminationMinimalSet.length = 9 ∧
    (∀ c, c ∈ terminationMinimalSet →
      satisfiesTerminationStatutory referenceDate (terminationMinimalSet.erase c) = false) ∧
    (∀ changes, satisfiesTerminationStatutory referenceDate changes = true →
      9 ≤ changes.length) := by
  constructor
  · decide +kernel
  · constructor
    · rfl
    · constructor
      · decide +kernel
      · intro changes hsat
        exact length_ge_of_covers terminationMinimalSet changes (by decide)
          ((termination_statutory_iff changes).mp hsat)

/-! ## Non-statutory blockers and U.S.-side paths (22 U.S.C. § 6064) -/

/-- Non-statutory facts and U.S.-side institutional acts that govern whether the embargo is
terminated, beyond amending Cuban written law. -/
structure ExternalConditions where
  /-- Political prisoners released and international human-rights prison inspections allowed
  (22 U.S.C. § 6065(a)(2)). -/
  politicalPrisonersReleased : Bool
  /-- Government does not include Fidel Castro or Raúl Castro (22 U.S.C. § 6065(a)(7)). -/
  noCastrosInGovernment : Bool
  /-- Adequate assurances for speedy and efficient distribution of assistance
  (22 U.S.C. § 6065(a)(8)). -/
  assistanceAssurancesGiven : Bool
  /-- Demonstrable respect for basic civil liberties and human rights in practice
  (22 U.S.C. §§ 6065(a)(6)(B), 6066(2)). -/
  humanRightsDemonstrated : Bool
  /-- Free and fair elections actually held under international observation
  (22 U.S.C. § 6066(1)). -/
  freeElectionsHeld : Bool
  /-- U.S. President submits a determination to Congress under 22 U.S.C. § 6063(c)(3) that a
  democratically elected government is in power (22 U.S.C. § 6064(c)). -/
  usPresidentialDetermination : Bool
  /-- Independent U.S.-side path: U.S. Congress repeals the Helms-Burton Act directly. -/
  usCongressRepealsAct : Bool
  deriving DecidableEq, Repr

/-- The state where only Cuban statutes are changed, with no factual certification or U.S.
action yet established. -/
def statutesOnly : ExternalConditions :=
  { politicalPrisonersReleased := false
    noCastrosInGovernment := false
    assistanceAssurancesGiven := false
    humanRightsDemonstrated := false
    freeElectionsHeld := false
    usPresidentialDetermination := false
    usCongressRepealsAct := false }

/-- The state where U.S. Congress repeals Pub. L. 104-114 directly. -/
def congressionalRepeal : ExternalConditions :=
  { politicalPrisonersReleased := false
    noCastrosInGovernment := false
    assistanceAssurancesGiven := false
    humanRightsDemonstrated := false
    freeElectionsHeld := false
    usPresidentialDetermination := false
    usCongressRepealsAct := true }

/-- Whether the Helms-Burton Act's embargo termination conditions are satisfied: either U.S.
Congress repeals the Act directly, or Cuba meets every statutory and factual requirement of
22 U.S.C. §§ 6065(a) and 6066 and the U.S. President submits the § 6064(c) determination. -/
def embargoCanTerminate (d : Date) (changes : List CubanLawChange)
    (ext : ExternalConditions) : Bool :=
  ext.usCongressRepealsAct ||
  (satisfiesTerminationStatutory d changes &&
   ext.politicalPrisonersReleased &&
   ext.noCastrosInGovernment &&
   ext.assistanceAssurancesGiven &&
   ext.humanRightsDemonstrated &&
   ext.freeElectionsHeld &&
   ext.usPresidentialDetermination)

/-- The OWL blockers that remain even after all nine Cuban statutory changes are enacted, when
factual actions and U.S. Presidential certification have not occurred. -/
def nonStatutoryBlockers : List Blocker :=
  [.gap "OWL/World/US/ is not yet opened in the text mirror, and five Cuban statutory domains \
     named in 22 U.S.C. §§ 6065–6066 (MININT/CDRs, unions/associations, media, international \
     observers, and market/property restitution) lie outside the 43 launch topics",
   .fact "22 U.S.C. § 6065(a)(2): release of all political prisoners and international prison \
     investigations",
   .fact "22 U.S.C. § 6065(a)(7): exclusion of Fidel Castro and Raúl Castro from the government",
   .fact "22 U.S.C. § 6065(a)(8): adequate assurances on distribution of assistance",
   .fact "22 U.S.C. § 6066(1)–(2): holding of internationally supervised free and fair elections \
     and demonstrated respect for basic civil liberties and human rights",
   .fact "22 U.S.C. § 6064(c) and § 6063(c)(3): discretionary U.S. Presidential determination \
     submitted to Congress that a democratically elected government is in power"]

/-- The OWL outcome for embargo termination given Cuban statutory changes and external conditions.
Because `OWL/World/US/` is not yet encoded in the text mirror, even when `embargoCanTerminate` is
true, a fully mirror-cited `determined` U.S. legal answer awaits the U.S. text mirror; when
`embargoCanTerminate` is false, the remaining non-statutory and U.S.-side blockers are returned. -/
def terminationOutcome (d : Date) (changes : List CubanLawChange)
    (ext : ExternalConditions) : Outcome Bool :=
  if embargoCanTerminate d changes ext then
    .undetermined
      [.gap "U.S. federal law (Pub. L. 104-114, 22 U.S.C. §§ 6021–6091) is not yet in \
         open-world-texts, so the U.S.-side termination effect cannot cite a mirror snapshot"]
  else
    .undetermined nonStatutoryBlockers (by simp [nonStatutoryBlockers])

/-- Amending all nine Cuban statutory domains alone does not terminate the Helms-Burton embargo:
factual Cuban actions and the U.S. President's statutory determination under 22 U.S.C. § 6064(c)
remain independent blockers. -/
theorem cuban_law_changes_alone_do_not_terminate_embargo :
    embargoCanTerminate referenceDate terminationMinimalSet statutesOnly = false ∧
    (terminationOutcome referenceDate terminationMinimalSet statutesOnly).stops =
      nonStatutoryBlockers := by
  decide +kernel

/-- Conversely, U.S. Congressional repeal of Pub. L. 104-114 terminates the Act with zero Cuban
law changes. -/
theorem us_congressional_repeal_needs_zero_cuban_changes :
    embargoCanTerminate referenceDate [] congressionalRepeal = true ∧
    ([] : List CubanLawChange).length = 0 := by
  decide +kernel

end OWL.Queries.CU.HelmsBurton
