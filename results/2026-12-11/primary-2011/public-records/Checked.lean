import UKLaw.Legislation.PublicRecords2011
open UKLaw UKLaw.Legislation.PublicRecords2011
example : correction = ⟨2012, 2, 23, by decide +kernel⟩ := by decide +kernel
example : first = ⟨2012, 2, 24, by decide +kernel⟩ := by decide +kernel
example : remainder = ⟨2013, 1, 1, by decide +kernel⟩ := by decide +kernel
example : forum = ⟨2014, 7, 1, by decide +kernel⟩ := by decide +kernel
example : dissolution = ⟨2021, 6, 28, by decide +kernel⟩ := by decide +kernel
example : power = ⟨2011, 4, 21, by decide +kernel⟩ := by decide +kernel
example : authorityDuty ⟨2012, 12, 31, by decide +kernel⟩ .established = .outsideScope := by decide +kernel
example : deadline remainder .established none .outstanding = .unknown := by decide +kernel
example : deadline remainder .established (some remainder) .outstanding = .late := by decide +kernel
example : deadline remainder .established (some remainder) (.filed remainder) = .timely := by decide +kernel
example : deadline remainder .unverified (some remainder) .outstanding = .unknown := by decide +kernel
example : preparation ⟨.established, .established, .established, .ruledOut,
    .established, .established, .established, .established, .established⟩ = .established := by decide +kernel
example : preparation ⟨.established, .established, .ruledOut, .ruledOut,
    .established, .established, .established, .established, .established⟩ = .ruledOut := by decide +kernel
example : forumBasis ⟨2014, 6, 30, by decide +kernel⟩ = .none := by decide +kernel
example : forumBasis forum = .original := by decide +kernel
example : forumBasis ⟨2021, 6, 27, by decide +kernel⟩ = .original := by decide +kernel
example : forumBasis dissolution = .continuing := by decide +kernel
example : planForFunctions ⟨2026, 12, 11, by decide +kernel⟩ .established .established
  .established .ruledOut .ruledOut = .required := by decide +kernel
example : commonPlan 2 .ruledOut .established = .permitted := by decide +kernel
