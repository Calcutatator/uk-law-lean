import UKLaw.Legislation.HolidayPayClaims

namespace UKLaw.ScottishUNCRC

open Std.Time

def assent2024 : PlainDate := ⟨2024, 1, 16, by decide +kernel⟩
def definitionsDay : PlainDate := ⟨2024, 1, 31, by decide +kernel⟩
def ordinaryDay : PlainDate := assent2024.addMonthsClip 6

inductive EnactingSource where
  | scottishParliament
  | scottishInstrumentWhollyEnabled
  | scottishInstrumentMixed (qualifyingProvision : Finding)
  | unitedKingdomParliament
  | otherEnactment
  | unknown
deriving DecidableEq, Repr

inductive Conferral where
  | byEnactment (receivingSource : EnactingSource)
  | nonStatutoryRule
  | unknown
deriving DecidableEq, Repr

/-- Section 42(2) uses the receiving enactment, including when another
    legislature inserted the text into it. -/
def conferralByInsertedWords (receivingSource _amendingSource : EnactingSource) : Conferral :=
  .byEnactment receivingSource

/-- Section 6(2)(b)(iii). The provision must either have used the relevant
    power originally or have been inserted through one of the specified routes. -/
def qualifiesWithinMixedInstrument (originallyUnderRelevantPower insertedByScottishAct insertedUnderRelevantPower : Finding) : Finding :=
  originallyUnderRelevantPower.or (insertedByScottishAct.or insertedUnderRelevantPower)

def relevantEnactment : EnactingSource → Finding
  | .scottishParliament | .scottishInstrumentWhollyEnabled => .established
  | .scottishInstrumentMixed fact => fact
  | .unitedKingdomParliament | .otherEnactment => .ruledOut
  | .unknown => .unverified

private def qualifyingEnactmentAndInsertion (containingEnactment : EnactingSource)
    (insertingEnactment : Option EnactingSource) : Finding :=
  (relevantEnactment containingEnactment).and (insertingEnactment.map relevantEnactment |>.getD .established)

/-- Section 6(3). A power inserted by an enactment outside the qualifying
    kinds does not count as a relevant enabling power. -/
def relevantEnablingPower (containingEnactment : EnactingSource) (insertingEnactment : Option EnactingSource) : Finding :=
  qualifyingEnactmentAndInsertion containingEnactment insertingEnactment

def relevantFunction (scottishCompetence : Finding) (conferral : Conferral) : Finding :=
  scottishCompetence.and <| match conferral with
  | .byEnactment receivingSource => relevantEnactment receivingSource
  | .nonStatutoryRule => .established
  | .unknown => .unverified

inductive Actor where
  | scottishMinisters
  | courtOrTribunal
  | otherPublicAuthority
  | personWithPublicFunctions (actOfPublicNature : Finding)
  | scottishParliament
  | parliamentaryProceedings
  | otherPerson
  | unknown
deriving DecidableEq, Repr

def publicAuthority : Actor → Finding
  | .scottishMinisters | .courtOrTribunal | .otherPublicAuthority => .established
  | .personWithPublicFunctions nature => nature
  | .scottishParliament | .parliamentaryProceedings | .otherPerson => .ruledOut
  | .unknown => .unverified

private def contrary : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

/-- The original section 6(4) and enacted replacement section 6A refer to
    the authority being required or entitled to take the particular action. -/
def excludedStatutoryWordsException (requiredOrEntitled : Finding)
    (containingEnactment : EnactingSource) (insertingEnactment : Option EnactingSource) : Finding :=
  requiredOrEntitled.and <| contrary <| qualifyingEnactmentAndInsertion containingEnactment insertingEnactment

/-- Section 6B requires compulsion by the relevant Scottish legislation.
    For an instrument, the parent Act must also prevent resolving the incompatibility. -/
def newScottishWordsException (required byActWithinSection29 byInstrumentWithinSection30
    parentPreventsRemoval : Finding) : Finding :=
  required.and (byActWithinSection29.or (byInstrumentWithinSection30.and parentPreventsRemoval))

inductive CompatibilityEdition where
  | originalException
  | replacementExceptions
  | appointmentUnresolved
deriving DecidableEq, Repr

def sectionSixUnlawfulness (onDay : PlainDate) (edition : CompatibilityEdition) (actor : Actor)
    (connectedToRelevantFunction incompatible excludedWordsException scottishWordsException : Finding) : Assessment Finding :=
  if compare onDay ordinaryDay == .lt then .outsideRule
  else
    let primaFacie := (publicAuthority actor).and (connectedToRelevantFunction.and incompatible)
    match edition with
    | .originalException => .established (primaFacie.and (contrary excludedWordsException))
    | .replacementExceptions =>
      .established (primaFacie.and (contrary (excludedWordsException.or scottishWordsException)))
    | .appointmentUnresolved =>
      if primaFacie == .ruledOut || excludedWordsException == .established then .established .ruledOut
      else .needsEvidence .appointment

inductive ProceedingsRoute where
  | civilClaim
  | relyInProceedings (broughtByOrAtInstigationOfPublicAuthority : Finding)
deriving DecidableEq, Repr

/-- Section 7(4) preserves the defence for earlier acts in proceedings
    brought by or at the instigation of a public authority. -/
def proceedingsTemporalGate (proceedingsDay actDay : PlainDate) (route : ProceedingsRoute) : Finding :=
  if compare proceedingsDay ordinaryDay == .lt then .ruledOut
  else if compare actDay ordinaryDay != .lt then .established
  else match route with
    | .civilClaim => .ruledOut
    | .relyInProceedings byPublicAuthority => byPublicAuthority

def lastDayUnderOneYearLimit (actDay eighteenthBirthday : PlainDate) : PlainDate :=
  let start := if compare actDay eighteenthBirthday == .lt then eighteenthBirthday else actDay
  HolidayPayClaims.lastDayBeginningWith start 12

/-- The equitable permission concerns the one-year period. A stricter
    procedural rule must be satisfied separately. -/
def civilClaimTiming (lodged actDay eighteenthBirthday : PlainDate) (equitablePermission stricterRuleSatisfied : Finding) : Finding :=
  let oneYear := if compare lodged (lastDayUnderOneYearLimit actDay eighteenthBirthday) != .gt then
    .established else equitablePermission
  (proceedingsTemporalGate lodged actDay .civilClaim).and (oneYear.and stricterRuleSatisfied)

/-- Sections 8(2) and (5) limit the award power. Section 8(3) separately
    requires consideration of necessity for just satisfaction. -/
def damagesAuthority (unlawful hasCivilDamagesPower paymentToCommissionerOrCommission : Finding) : Finding :=
  (unlawful.and hasCivilDamagesPower).and (contrary paymentToCommissionerOrCommission)

inductive ViewsOpportunity where
  | preferredManner
  | suitableManner
  | impracticable
  | incapacityEstablished
  | needsEvidence
deriving DecidableEq, Repr

/-- Section 9 applies to the choice of remedy. Capacity is presumed.
    Views that are expressed are weighed by age and maturity. -/
def remedyViewsOpportunity (incapacity practicable preferredMannerReasonable : Finding) : ViewsOpportunity :=
  if incapacity == .established then .incapacityEstablished
  else match practicable with
    | .ruledOut => .impracticable
    | .unverified => .needsEvidence
    | .established => match preferredMannerReasonable with
      | .established => .preferredManner
      | .ruledOut => .suitableManner
      | .unverified => .needsEvidence

theorem receivingActDeterminesStatutoryConferral :
    relevantFunction .established (conferralByInsertedWords .unitedKingdomParliament .scottishParliament) = .ruledOut ∧
    relevantFunction .established .nonStatutoryRule = .established ∧
    relevantEnablingPower .scottishParliament (some .unitedKingdomParliament) = .ruledOut := by decide +kernel

theorem originalAndProspectiveScottishExceptionsDiffer :
    newScottishWordsException .established .ruledOut .established .ruledOut = .ruledOut ∧
    newScottishWordsException .established .ruledOut .established .established = .established ∧
    sectionSixUnlawfulness ordinaryDay .originalException .otherPublicAuthority
      .established .established .ruledOut .established = .established .established ∧
    sectionSixUnlawfulness ordinaryDay .replacementExceptions .otherPublicAuthority
      .established .established .ruledOut .established = .established .ruledOut := by decide +kernel

theorem preCommencementActsCanSupportTheDefence :
    proceedingsTemporalGate ordinaryDay (ordinaryDay.addDays (-1)) .civilClaim = .ruledOut ∧
    proceedingsTemporalGate ordinaryDay (ordinaryDay.addDays (-1)) (.relyInProceedings .established) = .established ∧
    proceedingsTemporalGate ordinaryDay (ordinaryDay.addDays (-1)) (.relyInProceedings .unverified) = .unverified :=
  by decide +kernel

theorem oneYearDisregardsMinorityAndDoesNotOverrideStricterProcedure :
    lastDayUnderOneYearLimit ordinaryDay ⟨2026, 2, 1, by decide +kernel⟩ = ⟨2027, 1, 31, by decide +kernel⟩ ∧
    civilClaimTiming ⟨2026, 11, 1, by decide +kernel⟩ ordinaryDay ⟨2026, 2, 1, by decide +kernel⟩
      .established .ruledOut = .ruledOut := by decide +kernel

theorem effectiveReliefAndViewsRemainCaseSpecific :
    damagesAuthority .established .ruledOut .ruledOut = .ruledOut ∧
    damagesAuthority .established .established .established = .ruledOut ∧
    remedyViewsOpportunity .unverified .established .ruledOut = .suitableManner ∧
    remedyViewsOpportunity .established .established .established = .incapacityEstablished := by decide +kernel

end UKLaw.ScottishUNCRC
