import UKLaw.Core
import UKLaw.SourceDates
import UKLaw.Legislation.WelshTaxProcedure

namespace UKLaw.WelshTaxPower

open Std.Time SourceDates

/-- Section 9 starts the Act the day after assent. Sections 6(1)(b) and 7(1)
    count years beginning with that day. -/
def actStart : PlainDate := welshTaxActAssent.addDays 1
def reviewLastDay : PlainDate := (actStart.addYearsClip 4).addDays (-1)
def ordinaryLastDay : PlainDate := (actStart.addYearsClip 5).addDays (-1)

def leDay (a b : PlainDate) : Bool := (compare a b).isLE

/-- A chronological requirement can still need times or direct evidence when
    both events happened on the same day. -/
def before (a b : PlainDate) (sameDayOrder : Finding) : Finding :=
  match compare a b with
  | .lt => .established
  | .eq => sameDayOrder
  | .gt => .ruledOut

structure Extension where
  reviewPublished : PlainDate
  draftLaid : PlainDate
  draftApproved : PlainDate
  made : PlainDate
  commencement : PlainDate
  extensionFirstDay : PlainDate
  extensionLastDay : PlainDate
  ministersMade : Finding
  statutoryInstrument : Finding
  firstExercise : Finding
  draftApprovedBySenedd : Finding
  reviewBeforeOrAtLayingOnSameDay : Finding := .unverified
  layingBeforeApprovalOnSameDay : Finding := .unverified
  approvalBeforeMakingOnSameDay : Finding := .unverified

def find (ok : Bool) : Finding := if ok then .established else .ruledOut

/-- Section 7(2)–(5). This assessment covers authority, approval, use of
    the one extension, and the specified further period. -/
def requirements (e : Extension) : Finding :=
  [e.ministersMade, e.statutoryInstrument, e.firstExercise, e.draftApprovedBySenedd,
   before e.reviewPublished e.draftLaid e.reviewBeforeOrAtLayingOnSameDay,
   before e.draftLaid e.draftApproved e.layingBeforeApprovalOnSameDay,
   before e.draftApproved e.made e.approvalBeforeMakingOnSameDay,
   find (leDay e.draftApproved ordinaryLastDay),
   find (e.extensionFirstDay == ordinaryLastDay.addDays 1),
   find (leDay e.extensionFirstDay e.extensionLastDay),
   find (leDay e.extensionLastDay welshTaxPowerLatestEnd)].foldl Finding.and .established

/-- Supports the continuous extension made in 2026. A later or uncertain
    commencement needs its own assessment even if the draft was approved. -/
def continuousExtension (e : Extension) (asOf : PlainDate) : Finding :=
  (requirements e).and (find (leDay e.made e.commencement && leDay e.commencement asOf))
    |>.and (if leDay e.commencement ordinaryLastDay then .established else .unverified)

inductive Availability where
  | beforeTheAct
  | originalPeriod
  | extendedPeriod
  | afterThisExtension
  | extensionNotEstablished
deriving DecidableEq, Repr

/-- Duration of the power under the 2022 Act and this extension alone.
    The substantive conditions on exercising the power are separate. -/
def availability (e : Extension) (day : PlainDate) : Availability :=
  if !leDay actStart day then .beforeTheAct
  else if leDay day ordinaryLastDay then .originalPeriod
  else if continuousExtension e day != .established then .extensionNotEstablished
  else if leDay day e.extensionLastDay then .extendedPeriod
  else .afterThisExtension

/-- Section 7(6) preserves regulations that were validly made under section
    1 before expiry and would otherwise continue. It says nothing about
    later revocation or a separate expiry of those regulations. -/
def survivesExpiryAlone (e : Extension) (made : PlainDate) (validlyMade otherwiseContinues : Finding) : Finding :=
  match availability e made with
  | .originalPeriod | .extendedPeriod => validlyMade.and otherwiseContinues
  | .extensionNotEstablished => .unverified
  | .beforeTheAct | .afterThisExtension => .ruledOut

def extension2026 : Extension where
  reviewPublished := WelshTaxProcedure.reviewPublished
  draftLaid := WelshTaxProcedure.draftLaid
  draftApproved := WelshTaxProcedure.draftApproved
  made := welshTaxExtensionMade
  commencement := welshTaxExtensionCommencement
  extensionFirstDay := welshTaxExtendedStart
  extensionLastDay := welshTaxExtendedEnd
  ministersMade := .established
  statutoryInstrument := .established
  firstExercise := .established
  draftApprovedBySenedd := .established

theorem originalEndAgreesWithExtensionRecital :
    ordinaryLastDay = welshTaxUnextendedEnd ∧
    ordinaryLastDay.addDays 1 = welshTaxExtendedStart := by decide +kernel

theorem recorded2026ExtensionSatisfiesTheModeledConditions :
    leDay extension2026.reviewPublished reviewLastDay = true ∧
    requirements extension2026 = .established ∧
    continuousExtension extension2026 welshTaxExtensionCommencement = .established := by decide +kernel

theorem extensionHasNotStartedOnMakingDay :
    continuousExtension extension2026 welshTaxExtensionMade = .ruledOut := by decide +kernel

theorem durationAtTheBoundaries :
    availability extension2026 ordinaryLastDay = .originalPeriod ∧
    availability extension2026 welshTaxExtendedStart = .extendedPeriod ∧
    availability extension2026 welshTaxExtendedEnd = .extendedPeriod ∧
    availability extension2026 (welshTaxExtendedEnd.addDays 1) = .afterThisExtension := by decide +kernel

theorem theExtensionPowerCannotBeUsedAgain :
    requirements {extension2026 with firstExercise := .ruledOut} = .ruledOut := by decide +kernel

theorem regulationsCanSurviveThePowerThatMadeThem :
    survivesExpiryAlone extension2026 welshTaxExtendedEnd .established .established = .established ∧
    survivesExpiryAlone extension2026 welshTaxExtendedEnd .established .ruledOut = .ruledOut := by decide +kernel

end UKLaw.WelshTaxPower
