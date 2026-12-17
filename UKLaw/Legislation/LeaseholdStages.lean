import UKLaw.Legislation.Leasehold

namespace UKLaw.Leasehold.Stages

open Std.Time

/-- Leaf appointments in S.I. 2026/1128 regs. 2–5. Regulation 3(d) introduces
    three separate appointments and has no appointment of its own. -/
inductive AppointmentClause where
  | r2a | r2b | r2c | r2d | r2e | r2f | r2g | r2h | r2i | r2j | r2k | r2l
  | r3a | r3b | r3c | r3di | r3dii | r3diii | r3e | r3f | r3g | r3h | r3i | r3j
  | r4a | r4b | r4c | r4d | r4e | r4f | r4g | r4h | r4i | r4j
  | r5a | r5b | r5c | r5d | r5e | r5f | r5g
deriving DecidableEq, Repr

def AppointmentClause.day : AppointmentClause → PlainDate
  | .r2a | .r2b | .r2c | .r2d | .r2e | .r2f | .r2g | .r2h | .r2i | .r2j | .r2k | .r2l =>
      SourceDates.leaseholdEnglishRegulationMaking
  | .r3a | .r3b | .r3c | .r3di | .r3dii | .r3diii | .r3e | .r3f | .r3g | .r3h | .r3i | .r3j =>
      SourceDates.leaseholdEnglishRemainder
  | .r4a | .r4b | .r4c | .r4d | .r4e | .r4f | .r4g | .r4h | .r4i | .r4j =>
      SourceDates.leaseholdEnglandNovember2027
  | .r5a | .r5b | .r5c | .r5d | .r5e | .r5f | .r5g => SourceDates.leaseholdEnglandNovember2028

inductive SavingClause where
  | r6a | r6b | r6c | r6d | r6e | r6two
deriving DecidableEq, Repr

/-- The unit of the 2024 Act under consideration. A request about an entire
    section cannot be established by an appointment of particular subsections. -/
inductive Provision where
  | actSection (number : Nat) (subsection : Option Nat := none)
  | schedulePart (schedule part : Nat)
deriving DecidableEq, Repr

inductive Selector where
  | wholeSection (number : Nat)
  | subsections (number : Nat) (subsections : List Nat)
  | schedulePart (schedule part : Nat)
deriving DecidableEq, Repr

def Selector.covers (selector : Selector) (provision : Provision) : Bool :=
  match selector, provision with
  | .wholeSection n, .actSection m _ => n == m
  | .subsections n ss, .actSection m (some s) => n == m && ss.contains s
  | .schedulePart n p, .schedulePart m q => n == m && p == q
  | _, _ => false

/-- The enabling provision whose use is being considered, with Act and
    division encoded separately. -/
inductive RegulationPower where
  | landlordAndTenantAct1985Section (sectionId : String)
  | landlordAndTenantAct1985ScheduleParagraph (paragraphId : String)
  | commonholdAndLeaseholdReformAct2002Schedule11Paragraph (paragraphId : String)
deriving DecidableEq, Repr

inductive Purpose where
  | makeRegulations (power : RegulationPower)
  | other
deriving DecidableEq, Repr

/-- The referenced group of provisions as limited by the specified clauses.
    The question concerns the wording appointed or saved by those clauses. -/
inductive RelationTarget where
  | appointments (clauses : List AppointmentClause)
  | savings (clauses : List SavingClause)
deriving DecidableEq, Repr

inductive Condition where
  | makingRegulationsUnder (powers : List RegulationPower)
  | stillUncommenced
  | exceptSocialLandlords
  | exceptSection21
  | relatesTo (target : RelationTarget)
deriving DecidableEq, Repr

structure Rule where
  selector : Selector
  conditions : List Condition := []
deriving DecidableEq, Repr

private abbrev lta := RegulationPower.landlordAndTenantAct1985Section
private abbrev ltaSchedule := RegulationPower.landlordAndTenantAct1985ScheduleParagraph
private abbrev clraSchedule := RegulationPower.commonholdAndLeaseholdReformAct2002Schedule11Paragraph
private def related (clauses : List AppointmentClause) : List Condition := [.relatesTo (.appointments clauses)]
private def reg3dSubparagraphs : List AppointmentClause := [.r3di, .r3dii, .r3diii]
private def reg3aToF : List AppointmentClause := [.r3a, .r3b, .r3c] ++ reg3dSubparagraphs ++ [.r3e, .r3f]
private def reg4aToF : List AppointmentClause := [.r4a, .r4b, .r4c, .r4d, .r4e, .r4f]
private def reg5aToC : List AppointmentClause := [.r5a, .r5b, .r5c]

/-- Selectors and qualifications from the operative clauses of S.I. 2026/1128. -/
def appointmentRule : AppointmentClause → Rule
  | .r2a => ⟨.wholeSection 54, [.makingRegulationsUnder [lta "20B"]]⟩
  | .r2b => ⟨.subsections 55 [1, 3], [.makingRegulationsUnder [lta "21C"]]⟩
  | .r2c => ⟨.subsections 56 [1, 2, 3], [.makingRegulationsUnder [lta "21D", lta "21E", lta "28"]]⟩
  | .r2d => ⟨.subsections 57 [1, 2], [.makingRegulationsUnder [lta "21F", lta "21G"]]⟩
  | .r2e => ⟨.wholeSection 59, [.makingRegulationsUnder [lta "20G"]]⟩
  | .r2f => ⟨.subsections 60 [1, 2], [.makingRegulationsUnder [ltaSchedule "1A", ltaSchedule "1B", ltaSchedule "1C"]]⟩
  | .r2g => ⟨.wholeSection 61, [.makingRegulationsUnder [clraSchedule "4A"]]⟩
  | .r2h => ⟨.subsections 62 [1, 3, 4, 6, 7], [.makingRegulationsUnder
      [lta "20CA", lta "20CB", clraSchedule "5B", clraSchedule "5C"]]⟩
  | .r2i => ⟨.wholeSection 63, [.makingRegulationsUnder [lta "30J"]]⟩
  | .r2j => ⟨.wholeSection 68, []⟩
  | .r2k => ⟨.wholeSection 70, related [.r2l]⟩
  | .r2l => ⟨.schedulePart 11 1, []⟩
  | .r3a => ⟨.wholeSection 53, []⟩
  | .r3b => ⟨.wholeSection 54, [.stillUncommenced]⟩
  | .r3c => ⟨.wholeSection 57, [.stillUncommenced]⟩
  | .r3di => ⟨.subsections 58 [1], related [.r3dii, .r3diii]⟩
  | .r3dii => ⟨.subsections 58 [2], [.exceptSection21]⟩
  | .r3diii => ⟨.subsections 58 [3], related [.r3c]⟩
  | .r3e => ⟨.wholeSection 62, [.stillUncommenced]⟩
  | .r3f => ⟨.wholeSection 63, [.stillUncommenced]⟩
  | .r3g => ⟨.wholeSection 69, related reg3aToF⟩
  | .r3h => ⟨.wholeSection 70, related [.r3j]⟩
  | .r3i => ⟨.wholeSection 71, related (reg3aToF ++ [.r3g])⟩
  | .r3j => ⟨.schedulePart 11 2, related reg3aToF⟩
  | .r4a => ⟨.wholeSection 55, [.stillUncommenced, .exceptSocialLandlords]⟩
  | .r4b => ⟨.wholeSection 56, [.stillUncommenced, .exceptSocialLandlords]⟩
  | .r4c => ⟨.wholeSection 58, [.stillUncommenced, .exceptSocialLandlords]⟩
  | .r4d => ⟨.wholeSection 59, [.stillUncommenced]⟩
  | .r4e => ⟨.wholeSection 60, [.stillUncommenced]⟩
  | .r4f => ⟨.wholeSection 61, [.stillUncommenced]⟩
  | .r4g => ⟨.wholeSection 69, related reg4aToF⟩
  | .r4h => ⟨.wholeSection 70, related [.r4j]⟩
  | .r4i => ⟨.wholeSection 71, related (reg4aToF ++ [.r4g])⟩
  | .r4j => ⟨.schedulePart 11 2, related reg4aToF⟩
  | .r5a => ⟨.wholeSection 55, [.stillUncommenced]⟩
  | .r5b => ⟨.wholeSection 56, [.stillUncommenced]⟩
  | .r5c => ⟨.wholeSection 58, [.stillUncommenced]⟩
  | .r5d => ⟨.wholeSection 69, related reg5aToC⟩
  | .r5e => ⟨.wholeSection 70, related [.r5g]⟩
  | .r5f => ⟨.wholeSection 71, related (reg5aToC ++ [.r5d])⟩
  | .r5g => ⟨.schedulePart 11 2, related reg5aToC⟩

/-- Regulation 1(2). The arrangement finding concerns one with a social
    housing provider or its wholly owned subsidiary that puts management of
    the dwelling, building or estate with the provider or subsidiary. The
    landlord finding includes holders of a right to enforce a service charge. -/
structure LandlordFacts where
  privateRegisteredProvider : Finding
  localHousingAuthority : Finding
  landlordOfDwelling : Finding
  qualifyingManagementArrangement : Finding

def LandlordFacts.isSocialLandlord (facts : LandlordFacts) : Finding :=
  (facts.privateRegisteredProvider.or facts.localHousingAuthority).or
    (facts.landlordOfDwelling.and facts.qualifyingManagementArrangement)

structure Context where
  territory : Territory
  provision : Provision
  purpose : Option Purpose := none
  /-- The queried slice is relevant to the identified regulation-making purpose.
      The order's list of powers alone does not establish that relationship. -/
  purposeAppliesToProvision : Finding := .unverified
  alreadyInForce : PlainDate → Finding := fun _ => .unverified
  socialLandlord : Finding := .unverified
  relatesToSection21 : Finding := .unverified
  relatesTo : RelationTarget → Finding := fun _ => .unverified

private def complement : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

private def evaluate (ctx : Context) (day : PlainDate) : Condition → Finding × EvidenceNeeded
  | .makingRegulationsUnder powers =>
    ((match ctx.purpose with
       | none => .unverified
       | some (.makeRegulations power) => if powers.contains power then ctx.purposeAppliesToProvision else .ruledOut
       | some .other => .ruledOut), .subjectMatter)
  | .stillUncommenced => (complement (ctx.alreadyInForce day), .earlierCommencement)
  | .exceptSocialLandlords => (complement ctx.socialLandlord, .subjectMatter)
  | .exceptSection21 => (complement ctx.relatesToSection21, .referenceContext)
  | .relatesTo target => (ctx.relatesTo target, .referenceContext)

private def assessConditions (checked : List (Finding × EvidenceNeeded)) : Assessment Unit :=
  if checked.any (fun (finding, _) => finding == .ruledOut) then .outsideRule
  else match checked.find? (fun (finding, _) => finding == .unverified) with
  | some (_, fact) => .needsEvidence fact
  | none => .established ()

/-- Decide whether one clause of this English instrument appoints the date
    for the particular slice considered. Facts about earlier commencement
    concern that slice immediately before the appointed day. The result
    makes no determination about other orders or continuing application. -/
def appointment (clause : AppointmentClause) (ctx : Context) : Assessment CivilInstant :=
  let rule := appointmentRule clause
  if ctx.territory ≠ .england || !rule.selector.covers ctx.provision then .outsideRule
  else (assessConditions (rule.conditions.map (evaluate ctx clause.day))).andThen fun _ =>
    Interpretation.commencement1978 .parliamentAct (some SourceDates.leaseholdActAssent) (.specifiedDay clause.day)

theorem appointmentsOutsideEngland (clause : AppointmentClause) (ctx : Context)
    (outside : ctx.territory ≠ .england) : appointment clause ctx = .outsideRule := by
  simp [appointment, outside]

def savingRule : SavingClause → Rule
  | .r6a => ⟨.wholeSection 62, []⟩
  | .r6b => ⟨.wholeSection 63, []⟩
  | .r6c => ⟨.wholeSection 69, [.relatesTo (.savings [.r6a, .r6b])]⟩
  | .r6d => ⟨.wholeSection 70, [.relatesTo (.savings [.r6e])]⟩
  | .r6e => ⟨.schedulePart 11 2, [.relatesTo (.savings [.r6a, .r6b])]⟩
  | .r6two => ⟨.wholeSection 71, [.relatesTo (.savings [.r6a, .r6b])]⟩

def SavingClause.cutoff (clause : SavingClause) : PlainDate :=
  if clause = .r6two then SourceDates.leaseholdExistingLeaseSavingCutoff
  else SourceDates.leaseholdAmendmentSavingCutoff

inductive SavingEffect where
  | amendmentsHaveNoEffect
  | section71HasNoEffect
deriving DecidableEq, Repr

/-- Regulation 6 concerns effect in earlier-issued English proceedings. It
    does not move the appointed commencement date. The date at the boundary
    does not qualify as a proceeding issued before that day. -/
def saving (clause : SavingClause) (ctx : Context) (issuedOn : Option PlainDate) : Assessment SavingEffect :=
  let rule := savingRule clause
  let cutoff := clause.cutoff
  let issue := match issuedOn with
    | none => Finding.unverified
    | some day => if compare day cutoff == .lt then .established else .ruledOut
  if ctx.territory ≠ .england || !rule.selector.covers ctx.provision then .outsideRule
  else (assessConditions ((issue, .proceedingsCommencement) :: rule.conditions.map (evaluate ctx cutoff))).map
    fun _ => if clause = .r6two then .section71HasNoEffect else .amendmentsHaveNoEffect

end UKLaw.Leasehold.Stages
