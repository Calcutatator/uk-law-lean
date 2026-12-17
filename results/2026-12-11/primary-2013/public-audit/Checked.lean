import UKLaw.Legislation.WelshPublicAudit2013
open UKLaw.Legislation.WelshPublicAudit2013
def dates : Days := ⟨⟨2013, 7, 4, by decide +kernel⟩, ⟨2014, 4, 1, by decide +kernel⟩⟩
set_option maxHeartbeats 0
theorem checkedSaving :
    omission dates 1 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 2 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 3 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 4 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 5 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 6 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 7 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 8 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 9 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 10 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 11 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 12 = some ⟨2013, 7, 4, by decide +kernel⟩ ∧
    omission dates 13 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 14 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 15 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 16 = some ⟨2014, 4, 1, by decide +kernel⟩ ∧
    omission dates 0 = none ∧
    omission dates 17 = none ∧
    position dates ⟨2013, 7, 3, by decide +kernel⟩ ⟨(some ⟨2014, 3, 31, by decide +kernel⟩), .established, .established⟩ = .beforeSaving ∧
    position dates ⟨2013, 7, 4, by decide +kernel⟩ ⟨(some ⟨2014, 3, 31, by decide +kernel⟩), .established, .established⟩ = .originalStillPresent ∧
    position dates ⟨2014, 3, 31, by decide +kernel⟩ ⟨(some ⟨2014, 3, 31, by decide +kernel⟩), .established, .established⟩ = .originalStillPresent ∧
    position dates ⟨2014, 4, 1, by decide +kernel⟩ ⟨(some ⟨2014, 3, 31, by decide +kernel⟩), .established, .established⟩ = .saved ∧
    position dates ⟨2026, 12, 11, by decide +kernel⟩ ⟨(some ⟨2014, 3, 31, by decide +kernel⟩), .established, .established⟩ = .saved ∧
    position dates ⟨2014, 4, 1, by decide +kernel⟩ ⟨(some ⟨2014, 4, 1, by decide +kernel⟩), .established, .established⟩ = .outsideThisSaving ∧
    position dates ⟨2014, 4, 1, by decide +kernel⟩ ⟨none, .established, .established⟩ = .insufficientEvidence ∧
    position dates ⟨2014, 4, 1, by decide +kernel⟩ ⟨(some ⟨2014, 3, 31, by decide +kernel⟩), .ruledOut, .established⟩ = .outsideThisSaving ∧
    position dates ⟨2014, 4, 1, by decide +kernel⟩ ⟨(some ⟨2014, 3, 31, by decide +kernel⟩), .established, .ruledOut⟩ = .outsideThisSaving ∧
    position dates ⟨2014, 4, 1, by decide +kernel⟩ ⟨(some ⟨2014, 3, 31, by decide +kernel⟩), .established, .unverified⟩ = .insufficientEvidence := by
  decide +kernel
