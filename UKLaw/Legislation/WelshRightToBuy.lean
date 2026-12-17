import UKLaw.Evidence
import UKLaw.Interpretation.Periods

namespace UKLaw.WelshRightToBuy

open Std.Time
open UKLaw.Interpretation.Periods (lastDayBeginningWith)

def assentDay : PlainDate := ⟨2018, 1, 24, by decide +kernel⟩
def restrictionDay : PlainDate := (lastDayBeginningWith assentDay 2).addDays 1
def earliestPermittedAppointment : PlainDate := (lastDayBeginningWith assentDay 12).addDays 1
def abolitionDay : PlainDate := ⟨2019, 1, 26, by decide +kernel⟩
def savedEditionDay : PlainDate := abolitionDay.addDays (-1)

/-- Section 11 fixes the first two starts. S.I. 2018/100 appoints the
    third, for sections 6 and 7 and Schedule 1. -/
def sectionStart : Nat → Option PlainDate
  | 1 | 8 | 9 | 10 | 11 | 12 => some assentDay
  | 2 | 3 | 4 | 5 => some restrictionDay
  | 6 | 7 => some abolitionDay
  | _ => none

/-- Sections 2–5 initially restrict exercise in Wales. Section 6(2)
    repeals the restrictions at the abolition stage. -/
def restrictionsInOrdinaryForce (day : PlainDate) : Bool :=
  compare day restrictionDay != .lt && compare day abolitionDay == .lt

/-- Article 3(1)(a) of S.I. 2018/100 and regulation 5(1)(a) of S.I. 2019/110.
    The notice must be served on the landlord under section 122. -/
def noticeMeetsSaving (served : PlainDate) (compliedWithSection122 : Finding) : Finding :=
  if compare served abolitionDay == .lt then compliedWithSection122 else .ruledOut

/-- Article 3(1)(b) and regulation 5(1)(b) also cover a section 138(1)
    conveyance or grant following a qualifying notice. -/
def grantMeetsSaving (served : PlainDate) (compliedWithSection122
    qualifyingGrantFollowingNotice : Finding) : Finding :=
  (noticeMeetsSaving served compliedWithSection122).and qualifyingGrantFollowingNotice

/-- Both instruments preserve their scheduled provisions in the form
    in which they had effect on 25 January 2019. -/
def editionForSavedMatter : Finding → Assessment PlainDate
  | .established => .established savedEditionDay
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .accruedMatter

/-- Article 4 of S.I. 2018/100 separately preserves section 21 of the
    Housing Act 1996 in relation to disposals before abolition. -/
def purchaseGrantProvisionSurvives (disposal : PlainDate) (section21Applies : Finding) : Finding :=
  if compare disposal abolitionDay == .lt then section21Applies else .ruledOut

end UKLaw.WelshRightToBuy
