import UKLaw.Core

namespace UKLaw.Legislation.PrivyCouncilProcedure

open Std.Time

def oldRulesStart : PlainDate := PlainDate.ofYearMonthDayClip 2009 4 21
def newRulesStart : PlainDate := PlainDate.ofYearMonthDayClip 2024 12 2

/-- Article 1 sets the Order's general start. Article 2 and rule 1 set the
    separate start of the scheduled Rules. Article 3 ties revocation to the latter. -/
def orderStart (made : PlainDate) : PlainDate := made.addDays 1

inductive RulesEdition where
  | rules2009 | rules2024 | speciallyDirected | unverified
deriving DecidableEq, Repr

structure TransitionalEvidence where
  appealProceedingAtChange : Finding
  applicationOrNoticeUnderOldRulesBeforeChange : Finding
  directionDisplacingSaving : Finding
deriving DecidableEq, Repr

/-- Rule 63 preserves the 2009 Rules for either pending class. The evidence
    for an earlier filed document must identify a filing under old rule 11 or 18. -/
def rulesEdition (day : PlainDate) (evidence : TransitionalEvidence) : RulesEdition :=
  if compare day oldRulesStart == .lt then .unverified
  else if compare day newRulesStart == .lt then .rules2009
  else
    match evidence.appealProceedingAtChange.or evidence.applicationOrNoticeUnderOldRulesBeforeChange with
    | .ruledOut => .rules2024
    | .unverified => .unverified
    | .established =>
      match evidence.directionDisplacingSaving with
      | .established => .speciallyDirected
      | .ruledOut => .rules2009
      | .unverified => .unverified

inductive RefusalEvidence where
  | none
  | refusedOn (day : PlainDate)
  | unverified
deriving DecidableEq, Repr

inductive FilingStep where
  | requestPermission (decision : PlainDate) (lowerRefusal : RefusalEvidence)
  | proceedAfterCommitteeGrant (grant : PlainDate)
  | appealOnLowerDiscretionaryGrant (grant : PlainDate)
  | appealAsOfRightOnFinalLeave (leave : PlainDate)
deriving DecidableEq, Repr

/-- Rules 13(1), 19(1)(c) and 20(2). These dates measure the ordinary period
    from a dated order or decision. Rule 6 and relevant directions govern adjustments. -/
def nominalLastDay : FilingStep → Option PlainDate
  | .requestPermission decision .none => some (decision.addDays 56)
  | .requestPermission decision (.refusedOn refusal) =>
    let start := if compare refusal decision == .gt then refusal else decision
    some (start.addDays 56)
  | .requestPermission _ .unverified => none
  | .proceedAfterCommitteeGrant grant => some (grant.addDays 14)
  | .appealOnLowerDiscretionaryGrant grant | .appealAsOfRightOnFinalLeave grant =>
    some (grant.addDays 56)

structure CommitteeGrantEffects where
  applicationStandsAsNotice : Bool
  groundsLimitedToGrant : Bool
  intentionNoticeRequired : Bool
  serveRespondentsAndPriorInterveners : Bool
  serviceCertificateRequired : Bool
  rules20And21Apply : Bool
deriving DecidableEq, Repr

/-- Rule 19 sets the effect of a Committee grant and the duties after filing
    notice of intention to proceed. The certificate duty depends on portal status. -/
def committeeGrantEffects (nonPortal : Bool) : CommitteeGrantEffects :=
  ⟨true, true, true, true, nonPortal, false⟩

inductive FilingEvent where
  | completedPortalFiling (localTime : CivilInstant)
  | deliveredInPerson (localTime : CivilInstant)
  | deliveredByTrackedService (confirmedDelivery : CivilInstant)
  | sentElectronically (localTime : CivilInstant)
deriving DecidableEq, Repr

/-- Rule 7 distinguishes the permissible methods and what event counts as
    filing. The input for a portal event is a filing under the practice direction. -/
def ordinaryFilingInstant (portalParty : Bool) : FilingEvent → Option CivilInstant
  | .completedPortalFiling instant => if portalParty then some instant else none
  | .deliveredInPerson instant | .deliveredByTrackedService instant | .sentElectronically instant =>
    if portalParty then none else some instant

/-- Consecutive evidence from the nominal last day. An unverified Registry
    day before the first confirmed opening prevents establishing that opening. -/
def firstOpenDay (day : PlainDate) : List Finding → Option PlainDate
  | [] | .unverified :: _ => none
  | .established :: _ => some day
  | .ruledOut :: later => firstOpenDay (day.addDays 1) later

inductive TimeTreatment where
  | ordinary
  | reviewedAdjustedBoundary (localExclusiveEnd : CivilInstant)
  | unverified
deriving DecidableEq, Repr

/-- Rule 6(4) extends a Registry deadline to its next open day and uses midnight
    in the place of the act. The ordinary branch requires evidence addressing
    directions, funding extensions and the portal practice direction on downtime. -/
def registryDeadlineExclusive (step : FilingStep) (opening : List Finding)
    (treatment : TimeTreatment) : Option CivilInstant :=
  match treatment with
  | .unverified => none
  | .reviewedAdjustedBoundary boundary => some boundary
  | .ordinary => do
    let nominal ← nominalLastDay step
    let last ← firstOpenDay nominal opening
    return CivilInstant.beginningOfDay (last.addDays 1)

def filingBeforeBoundary (filed deadlineExclusive : Option CivilInstant) : Finding :=
  match filed, deadlineExclusive with
  | some filed, some boundary =>
    if compare filed boundary == .lt then .established else .ruledOut
  | _, _ => .unverified

theorem unknownLowerRefusalDoesNotSetPermissionDeadline (decision : PlainDate) :
    nominalLastDay (.requestPermission decision .unverified) = none := rfl

theorem savedEarlierFilingUnlessDirectedOtherwise (day : PlainDate)
    (covered : compare day oldRulesStart ≠ .lt) :
    rulesEdition day ⟨.unverified, .established, .ruledOut⟩ = .rules2009 := by
  simp [rulesEdition, Finding.or, covered]

theorem nonPortalCertificateDuty :
    (committeeGrantEffects true).serviceCertificateRequired = true ∧
    (committeeGrantEffects false).serviceCertificateRequired = false := by decide

end UKLaw.Legislation.PrivyCouncilProcedure
