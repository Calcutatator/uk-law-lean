import UKLaw.Evidence
import UKLaw.Interpretation.Periods

namespace UKLaw.EdinburghBakersFund

open Std.Time
open UKLaw.Interpretation.Periods (lastDayBeginningWith)

def assentDay : PlainDate := ⟨2018, 1, 12, by decide +kernel⟩
def firstPaymentDay : PlainDate := assentDay.addDays 1
def lastPaymentDay : PlainDate := lastDayBeginningWith firstPaymentDay 1
def transferDay : PlainDate := lastPaymentDay.addDays 2
def dissolutionDay : PlainDate := lastPaymentDay.addDays 3

/-- Section 5 separately starts the transfer and dissolution provisions. -/
def sectionStart : Nat → Option PlainDate
  | 1 | 4 | 5 | 6 => some firstPaymentDay
  | 2 => some transferDay
  | 3 => some dissolutionDay
  | _ => none

def eligibilityDay : PlainDate := ⟨2015, 11, 13, by decide +kernel⟩

/-- Section 1(1) and (3) permits one payment per qualifying person.
    Membership and entitlement under the 1813 Act require evidence. -/
def mayPayCapital (day : PlainDate) (wifeOfContributingMemberOnEligibilityDay
    wouldReceiveAnnuityIfWidowed priorSection1Payment : Finding) : Finding :=
  if compare day firstPaymentDay != .lt && compare day lastPaymentDay != .gt then
    wifeOfContributingMemberOnEligibilityDay.and
      (wouldReceiveAnnuityIfWidowed.and priorSection1Payment.not)
  else .ruledOut

/-- Under section 1(2), acceptance of a payment under section 1 removes
    the entitlement to future annuity payments if the recipient is widowed. -/
def futureAnnuityLost (acceptedSection1Payment : Finding) : Finding :=
  acceptedSection1Payment

def successorCharityNumber : String := "SC047164"

/-- Section 2 vests the fund's remaining property, rights, interests and liabilities. -/
def vestingOccurredBy (day : PlainDate) : Bool := compare day transferDay != .lt

/-- Section 3 dissolves the fund and repeals the 1813 Act on the same day. -/
def dissolvedAndRepealedBy (day : PlainDate) : Bool := compare day dissolutionDay != .lt

end UKLaw.EdinburghBakersFund
