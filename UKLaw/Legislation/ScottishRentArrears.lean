import UKLaw.Core
import UKLaw.SourceDates

namespace UKLaw.ScottishRentArrears

def originalInstrument : String := "ssi/2020/304"

private def transition : CivilInstant := .beginningOfDay SourceDates.scottishRentArrearsTransition

inductive PrintedReference where
  | preActionRequirements
  | regulation3HousingPower
  | regulation4TenancyPower
  | other
deriving DecidableEq, Repr

inductive OperativeReference where
  | preActionProtocol
  | enactment (id : String)
deriving DecidableEq, Repr

structure Continuation where
  instrument : String
  deemedAuthorities : List String
  doesNotAffectApplicationThroughSection48 : Bool
deriving DecidableEq, Repr

private def housingAuthority : String := "ukpga/1988/43/section/18/4A/b"
private def tenancyAuthority : String := "asp/2016/19/schedule/3/paragraph/12/4/b"

private def underSection49 (atTime : CivilInstant) (instrument : String) (result : Assessment α) :
    Assessment α :=
  if compare atTime transition == .lt || instrument != originalInstrument then .outsideRule
  else result

/-- Coronavirus (Recovery and Reform) (Scotland) Act 2022 ss. 49(1), (2), (4) and 59(1).
    This assesses the specific statutory continuation despite the former expiry terms, from
    1 October 2022. It leaves whether a case independently qualifies under s. 48 open. -/
def continuationUnderSection49 (atTime : CivilInstant) (instrument : String) : Assessment Continuation :=
  underSection49 atTime instrument <|
    .established ⟨instrument, [housingAuthority, tenancyAuthority], true⟩

/-- Section 49(3) supplies three readings of provisions of the continued instrument. -/
def referenceUnderSection49 (atTime : CivilInstant) (instrument : String) (reference : PrintedReference) :
    Assessment OperativeReference :=
  underSection49 atTime instrument <|
    match reference with
    | .preActionRequirements => .established .preActionProtocol
    | .regulation3HousingPower => .established (.enactment housingAuthority)
    | .regulation4TenancyPower => .established (.enactment tenancyAuthority)
    | .other => .outsideRule

end UKLaw.ScottishRentArrears
