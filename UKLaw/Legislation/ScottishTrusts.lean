import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Interpretation.TransitoryPeriod
import UKLaw.Legislation.ScottishTrustsSources

namespace UKLaw.ScottishTrusts

open Std.Time ScottishTrustsSources Interpretation.AppointedCommencement Interpretation.TransitoryPeriod

private def before (earlier later : PlainDate) : Bool := (compare earlier later).isLT

private def observed (condition : Bool) : Finding :=
  if condition then .established else .ruledOut

private def absent : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

/-- The Chapter 8 row of S.S.I. 2026/323. Paragraph 65(9)(h)(ii) is a whole
    subdivision exception. The other exceptions concern particular text. -/
def courtAppointment (path : String) : Interpretation.AppointedCommencement.Reading :=
  let appointment : Appointment := ⟨⟨courtSections, courtExcludedProvisionPaths⟩,
    .namedDay secondTrustAppointment, none, [], .ordinary⟩
  appointment.read path ⟨none, []⟩ none courtTextuallyLimitedPaths

def interimSaving : Period Unit := ⟨secondTrustAppointment, .fullCommencement ()⟩

/-- The source capture establishes the absence of a full appointment through
    its date. Evaluating later cases requires evidence about section 46(1). -/
def section46EvidenceAtCapture : FullCommencement := .incompleteThrough trustAuditDay

structure PrivatePurposeTrustFacts where
  arrangementIsATrust : Finding
  propertyHeldForSpecificNonPublicPurpose : Finding
  constitutedSolelyForSpecificBeneficiaryOrPotentialBeneficiary : Finding
deriving DecidableEq, Repr

/-- Section 46(1) supplies the definition for regulation 3(2). It is used here
    to classify a trust for the saving. Whether an arrangement is a trust is
    a separate premise under the law applicable to the case. -/
def satisfiesPrivatePurposeTest (caseFacts : PrivatePurposeTrustFacts) : Finding :=
  (caseFacts.arrangementIsATrust.and caseFacts.propertyHeldForSpecificNonPublicPurpose).and
    (absent caseFacts.constitutedSolelyForSpecificBeneficiaryOrPotentialBeneficiary)

inductive SavingPermission where
  | courtMayApplyRepealedRule
deriving DecidableEq, Repr

/-- Regulation 3(2). The evidence identifies a rule of Scots trust law repealed
    by the 2024 Act for the use in question. This permission leaves the merits
    of applying that rule to the case for the court. -/
def courtMayContinueFormerRule (asOf : PlainDate) (section46Full : FullCommencement)
    (ruleRepealedByTheActForThisUse : Finding) (caseFacts : PrivatePurposeTrustFacts) : Assessment SavingPermission :=
  let saving := (interimSaving.read (fun _ => section46Full) asOf).isOperative
  match (saving.and ruleRepealedByTheActForThisUse).and (satisfiesPrivatePurposeTest caseFacts) with
  | .established => .established .courtMayApplyRepealedRule
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .applicableRegime

inductive Former1921RuleUse where
  | section3cForSpecifiedCoTrusteeDecision
  | elsewhereIn1921Act
  | section3cWithDecisionScopeUnverified
deriving DecidableEq, Repr

/-- Section 87 and Schedule 2. The first order reaches section 3(c) only so
    far as it relates to decisions under section 9(2)–(4), (7) or (8)(a).
    The second order appoints the rest of the repeal. -/
def repeal1921ActBy (asOf : PlainDate) (formerUse : Former1921RuleUse) : Finding :=
  if before asOf firstTrustAppointment then .ruledOut
  else if !before asOf secondTrustAppointment then .established
  else match formerUse with
    | .section3cForSpecifiedCoTrusteeDecision => .established
    | .elsewhereIn1921Act => .ruledOut
    | .section3cWithDecisionScopeUnverified => .unverified

private def words (content : String) : List (List Char) :=
  (content.toList.splitOnP fun char => !char.isAlphanum).filter fun word => !word.isEmpty

private def adjacentWordsPresent (first second : List Char) : List (List Char) → Bool
  | word :: (next :: rest) =>
    (word == first && next == second) || adjacentWordsPresent first second (next :: rest)
  | _ => false

def enactedSection69HasQuotedWords : Bool :=
  match words quotedSection69Exclusion with
  | [first, second] => adjacentWordsPresent first second (words enactedSection69Opening)
  | _ => false

inductive Section69ExclusionReading where
  | literalQuote
  | enactedPlural
deriving DecidableEq, Repr

/-- Regulation 3(3) supplies the opening replacement for the duration of the
    saving. The supplied reading of the schedule determines whether the
    exclusion also removes the plural words. -/
def temporarySection69Opening (asOf : PlainDate) (section46Full : FullCommencement)
    (reading : Option Section69ExclusionReading) : Assessment String :=
  match interimSaving.read (fun _ => section46Full) asOf with
  | .beforeStart | .ended => .outsideRule
  | .needsEndEvidence => .needsEvidence .endingDate
  | .applies => match reading with
    | none => .needsEvidence .referenceContext
    | some reading =>
      let original := enactedSection69Opening.toList
      let removed := (match reading with
        | .literalQuote => temporaryWordsReplaced
        | .enactedPlural => temporaryWordsReplaced ++ " or supervisors").toList
      if removed.isPrefixOf original then
        .established (String.ofList (temporaryReplacement.toList ++ original.drop removed.length))
      else .needsEvidence .referenceContext

structure CohabitantApplicationFacts where
  diedIntestate : Finding
  domiciledInScotlandImmediatelyBeforeDeath : Finding
  cohabitingWithSurvivingApplicantImmediatelyBeforeDeath : Finding
deriving DecidableEq, Repr

/-- The period in section 29(6), using the 2006 case cutoff and the 2026
    amendment. A death before the amendment followed by a later application
    requires a reading of the transition. The period is measured from the
    day of death, with the expiry of a particular period assessed separately. -/
def cohabitantApplicationMonths (deathDay applicationDay : PlainDate)
    (facts : CohabitantApplicationFacts) : Assessment Nat :=
  let dateScope := observed (!before deathDay cohabitantFirstDay && !before applicationDay deathDay)
  let caseScope := (facts.diedIntestate.and facts.domiciledInScotlandImmediatelyBeforeDeath).and
    facts.cohabitingWithSurvivingApplicantImmediatelyBeforeDeath
  match dateScope.and caseScope with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter
  | .established =>
    if before applicationDay secondTrustAppointment then .established formerCohabitantMonths
    else if before deathDay secondTrustAppointment then .needsEvidence .applicableRegime
    else .established appointedCohabitantMonths

private def privatePurposeCase : PrivatePurposeTrustFacts := ⟨.established, .established, .ruledOut⟩

theorem theChapterEightAppointmentReservesTheListedParts :
    courtAppointment "section/58/2" = .date secondTrustAppointment .ordinary ∧
    courtAppointment "section/58/4/b" = .partOfProvision ∧
    courtAppointment "section/65/9/h/ii" = .outsideScope ∧
    courtAppointment "section/69/1" = .partOfProvision ∧
    courtAppointment "section/69/2" = .date secondTrustAppointment .ordinary ∧
    courtAppointment "section/69/3" = .partOfProvision ∧
    courtAppointment "section/46/1" = .outsideScope := by
  decide +kernel

theorem theSavingHasDistinctStartAndEndEvidence :
    let throughStart := FullCommencement.incompleteThrough secondTrustAppointment
    courtMayContinueFormerRule trustAuditDay section46EvidenceAtCapture .established privatePurposeCase = .outsideRule ∧
    courtMayContinueFormerRule secondTrustAppointment section46EvidenceAtCapture .established privatePurposeCase = .needsEvidence .applicableRegime ∧
    courtMayContinueFormerRule secondTrustAppointment throughStart .established privatePurposeCase = .established .courtMayApplyRepealedRule ∧
    courtMayContinueFormerRule secondTrustAppointment throughStart .ruledOut privatePurposeCase = .outsideRule ∧
    courtMayContinueFormerRule secondTrustAppointment (.onDay secondTrustAppointment) .established privatePurposeCase = .outsideRule := by
  decide +kernel

theorem theDefinitionDoesNotResolveWhetherTheArrangementIsATrust :
    satisfiesPrivatePurposeTest privatePurposeCase = .established ∧
    satisfiesPrivatePurposeTest { privatePurposeCase with arrangementIsATrust := .unverified } = .unverified ∧
    satisfiesPrivatePurposeTest { privatePurposeCase with constitutedSolelyForSpecificBeneficiaryOrPotentialBeneficiary := .established } = .ruledOut := by
  decide +kernel

theorem theRepealOfThe1921ActHasTwoStages :
    repeal1921ActBy firstTrustAppointment .section3cForSpecifiedCoTrusteeDecision = .established ∧
    repeal1921ActBy firstTrustAppointment .elsewhereIn1921Act = .ruledOut ∧
    repeal1921ActBy firstTrustAppointment .section3cWithDecisionScopeUnverified = .unverified ∧
    repeal1921ActBy secondTrustAppointment .elsewhereIn1921Act = .established := by
  decide +kernel

theorem thePrintedSingularDoesNotMatchTheEnactedPlural :
    enactedSection69HasQuotedWords = false ∧
    adjacentWordsPresent "or".toList "supervisors".toList (words enactedSection69Opening) = true := by
  decide +kernel

theorem theSection69SubstitutionUsesTheSuppliedReading :
    temporarySection69Opening secondTrustAppointment (.incompleteThrough secondTrustAppointment) none = .needsEvidence .referenceContext ∧
    temporarySection69Opening secondTrustAppointment (.incompleteThrough secondTrustAppointment) (some .enactedPlural) =
      .established "Trustees or protectors under a trust deed, or any other person with an interest in the trust property, may apply to the Court of Session for a direction on questions relating to—" ∧
    temporarySection69Opening secondTrustAppointment (.incompleteThrough secondTrustAppointment) (some .literalQuote) =
      .established "Trustees or protectors or supervisors under a trust deed, or any other person with an interest in the trust property, may apply to the Court of Session for a direction on questions relating to—" ∧
    temporarySection69Opening secondTrustAppointment (.onDay secondTrustAppointment) (some .enactedPlural) = .outsideRule := by
  decide +kernel

theorem theCohabitantPeriodDependsOnTheCaseDates :
    let qualifying : CohabitantApplicationFacts := ⟨.established, .established, .established⟩
    let beforeFirst : PlainDate := ⟨2006, 5, 3, by decide +kernel⟩
    cohabitantApplicationMonths beforeFirst cohabitantFirstDay qualifying = .outsideRule ∧
    cohabitantApplicationMonths cohabitantFirstDay cohabitantFirstDay qualifying = .established 6 ∧
    cohabitantApplicationMonths trustAuditDay trustAuditDay qualifying = .established 6 ∧
    cohabitantApplicationMonths trustAuditDay secondTrustAppointment qualifying = .needsEvidence .applicableRegime ∧
    cohabitantApplicationMonths secondTrustAppointment secondTrustAppointment qualifying = .established 12 ∧
    cohabitantApplicationMonths secondTrustAppointment secondTrustAppointment
      { qualifying with domiciledInScotlandImmediatelyBeforeDeath := .unverified } = .needsEvidence .subjectMatter := by
  decide +kernel

end UKLaw.ScottishTrusts
