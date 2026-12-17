import UKLaw.Legislation.ConstructionPayments2009

namespace ConstructionPaymentCases
open Std.Time UKLaw UKLaw.Legislation.ConstructionPayments2009
set_option maxHeartbeats 0

-- A stipulated calendar with no exclusions in this interval.
def jan (n : Nat) : PlainDate := (⟨2024,1,1,by decide⟩ : PlainDate).addDays (Day.Offset.ofNat (n-1))
def ordinary : Excluded := fun _ => .ruledOut
def exceptionDay : Excluded := fun d => if d == jan 6 then .established else .ruledOut
def unknownDay : Excluded := fun d => if d == jan 5 then .unverified else .ruledOut
def time (n : Nat) : CivilInstant := ⟨jan n, 3600, by decide⟩
def notice (n v : Nat) : Notice :=
  ⟨time n, some v, .established, .established, .established, .established⟩
def contract : Account where
  scope := some .otherEW
  entered := some ⟨2011,10,1,by decide⟩
  route := .payer
  due := jan 3
  required := jan 8
  finalDay := jan 19
  correctNoticeTerms := .established
  contractualNotice := none
  applicationAllowed := .established
  earlier := none
  replacement := some (notice 11 80000)

def defaulted : Notified := ⟨.defaultNotice, time 11, 80000, jan 22⟩

example : notifiedSum contract ordinary = .notified defaulted := by decide +kernel
example : notifiedSum {contract with scope := some .scotland} ordinary = .outsideTime := by decide +kernel
example : notifiedSum {contract with entered := none} ordinary = .unresolved := by decide +kernel
example : notifiedSum {contract with required := jan 9} ordinary = .schemeRequired := by decide +kernel
example : noticePeriodOK exceptionDay (jan 3) (jan 9) = .established := by decide +kernel
example : notifiedSum contract unknownDay = .unresolved := by decide +kernel
example : notifiedSum {contract with contractualNotice := some (notice 8 0)} ordinary =
    .notified ⟨.payerSide, time 8, 0, jan 19⟩ := by decide +kernel
example : notifiedSum {contract with contractualNotice := some {notice 8 0 with basis := .ruledOut}} ordinary =
    .notified defaulted := by decide +kernel
example : notifiedSum {contract with contractualNotice := some {notice 8 0 with basis := .unverified}} ordinary =
    .unresolved := by decide +kernel
example : notifiedSum {contract with route := .payee} ordinary = .noNotice := by decide +kernel
example : notifiedSum {contract with route := .payee, contractualNotice := some (notice 8 50000)} ordinary =
    .notified ⟨.payeeSide, time 8, 50000, jan 19⟩ := by decide +kernel
example : notifiedSum {contract with earlier := some (notice 6 30000)} ordinary =
    .notified ⟨.earlierApplication, time 6, 30000, jan 19⟩ := by decide +kernel
example : notifiedSum {contract with earlier := some (notice 6 30000), applicationAllowed := .unverified} ordinary =
    .unresolved := by decide +kernel
example : notifiedSum {contract with replacement := some (notice 8 70000)} ordinary = .noNotice := by decide +kernel
example : payLessValid defaulted (notice 10 0) (some 7) ordinary = .ruledOut := by decide +kernel
example : payLessValid defaulted {notice 11 0 with atTime := .beginningOfDay (jan 11)}
    (some 7) ordinary = .ruledOut := by decide +kernel
example : payLessValid defaulted (notice 11 0) (some 7) ordinary = .established := by decide +kernel
example : payLessValid defaulted (notice 15 0) (some 7) ordinary = .established := by decide +kernel
example : payLessValid defaulted (notice 16 0) (some 7) ordinary = .ruledOut := by decide +kernel
example : payLessValid defaulted (notice 15 0) none ordinary = .unverified := by decide +kernel
example : balance defaulted (some (notice 15 55000)) (some 7) ordinary .ruledOut .unverified 5000 =
    .payable 50000 (jan 22) := by decide +kernel
example : balance defaulted (some (notice 16 55000)) (some 7) ordinary .ruledOut .unverified 5000 =
    .payable 75000 (jan 22) := by decide +kernel
example : balance defaulted none none ordinary .established .established 0 =
    .noDutyUnder111_1 := by decide +kernel
example : balance defaulted none none ordinary .established .unverified 0 = .unresolved := by decide +kernel
example : adjudication defaulted (some 55000) 65000 (jan 20) (jan 22) ordinary =
    some (10000, jan 27) := by decide +kernel
example : adjudication defaulted (some 55000) 65000 (jan 12) (jan 22) ordinary =
    some (10000, jan 22) := by decide +kernel
example : adjudication defaulted none 90000 (jan 20) (jan 22) ordinary = none := by decide +kernel
example : adjudication defaulted (some 55000) 55000 (jan 20) (jan 22) ordinary = none := by decide +kernel
example : failsMechanism ⟨.established,.ruledOut,.established,.established,.ruledOut⟩ = .ruledOut := by decide
example : failsMechanism ⟨.established,.ruledOut,.established,.ruledOut,.ruledOut⟩ = .established := by decide
example : failsMechanism ⟨.established,.established,.unverified,.unverified,.ruledOut⟩ = .ruledOut := by decide
example : failsMechanism ⟨.unverified,.unverified,.unverified,.unverified,.established⟩ = .established := by decide
end ConstructionPaymentCases
