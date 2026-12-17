import UKLaw.Legislation.RemoteGambling2014

namespace UKLaw.Legislation.GamblingContinuationLicences

open Std.Time RemoteGambling2014

def transitionOrderStart : PlainDate := ⟨2014, 7, 16, by decide +kernel⟩
def originalApplicationCutoff : PlainDate := ⟨2014, 9, 16, by decide +kernel⟩
def extendedApplicationCutoff : PlainDate := ⟨2014, 10, 23, by decide +kernel⟩
def determinationCutoff : PlainDate := revisedAppointment
def firstRecurringFeeCutoff : PlainDate := ⟨2015, 11, 1, by decide +kernel⟩

inductive StateUnderArticle2 where
  | eeaState
  | gibraltar
  | isleOfMan
  | alderney
  | tasmania
  | antiguaAndBarbuda
  | other
deriving DecidableEq, Repr

def isRelevantState (state : StateUnderArticle2) : Bool := state != .other

structure ApplicationEvidence where
  advanceApplication : Finding
  appliedOn : Option PlainDate
  qualifyingProviderRelationship : Finding
  facilitiesProvidedInGreatBritainAtApplication : Finding
  arrangementsSubjectToRelevantStatesGamblingLaw : Finding
  finallyDeterminedByAppointmentCutoff : Finding
deriving DecidableEq, Repr

private def appliedBy (cutoff : PlainDate) : Option PlainDate → Finding
  | none => .unverified
  | some day => if compare day cutoff == .gt then .ruledOut else .established

/-- Duty at the transition under S.I. 2014/1641 art. 3 as amended.
    The relationship evidence covers the applicant and the identified
    company relationship in art. 3(2). The provider facts concern the
    actual facilities and arrangements on the application date. -/
def continuationLicenceRequired (f : ApplicationEvidence) : Finding :=
  f.advanceApplication.and ((appliedBy extendedApplicationCutoff f.appliedOn).and
    (f.qualifyingProviderRelationship.and (f.facilitiesProvidedInGreatBritainAtApplication.and
      (f.arrangementsSubjectToRelevantStatesGamblingLaw.and f.finallyDeterminedByAppointmentCutoff.not))))

/-- Art. 3(3) limits the continuation licence to the facilities identified
    in the Commission's finding about provision in Great Britain on the application date. -/
def facilityCoveredByContinuationLicence (licenceIssued facilityWithinCommissionsFinding : Finding) : Finding :=
  licenceIssued.and facilityWithinCommissionsFinding

/-- Art. 4(3) terminates the continuation licence at the first qualifying
    event. Each input establishes whether its event has occurred by the inquiry. -/
def continuationLicenceEndedByInquiry (finalDetermination cessationUnder2005Act : Finding) : Finding :=
  finalDetermination.or cessationUnder2005Act

inductive RecurringFeeRule where
  | afterNewLicenceUnderArticle5
  | afterVariationUnderArticle6
  | afterRefusalOfVariationUnderArticle6
  | variationWithoutContinuationLicenceUnderArticle7
deriving DecidableEq, Repr

/-- The boundary is exclusive. Under art. 7(3) it is supplied by the
    grant-date anniversary for the particular annual payment. -/
def annualFeeMustBePaidBefore (rule : RecurringFeeRule) (year : Int)
    (ruleApplies : Finding) (grantAnniversary : Option PlainDate := none) : Assessment PlainDate :=
  match ruleApplies with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter
  | .established =>
    match rule with
    | .variationWithoutContinuationLicenceUnderArticle7 =>
      match grantAnniversary with
      | some boundary => .established boundary
      | none => .needsEvidence .anniversaryDate
    | _ =>
      if year < firstRecurringFeeCutoff.year then .outsideRule
      else .established (PlainDate.ofYearMonthDayClip year firstRecurringFeeCutoff.month 1)

theorem eachCessationRouteIsSufficient (other : Finding) :
    continuationLicenceEndedByInquiry .established other = .established ∧
      continuationLicenceEndedByInquiry other .established = .established := by
  cases other <;> decide +kernel

end UKLaw.Legislation.GamblingContinuationLicences
