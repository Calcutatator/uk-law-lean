import UKLaw.Legislation.EqualityDirect2010

open UKLaw.Legislation.EqualityDirect2010

namespace UKLaw.CheckedEqualityDirect2010

def aim : AgeCase := ⟨.established, .established, .established, .established, .established, .established⟩
def like : Comparison := ⟨false, .ruledOut, .ruledOut, .ruledOut, .established⟩
def noLess : Comparison := {like with lessFavourable := .ruledOut}
def unionContrast : Comparison := {like with materialUnionDifference := .established}
def abilityContrast : Comparison := {like with materialAbilityDifference := .established}
def age : Claim := {ground := .age, actorShares := .unverified, becauseOfGround := .established,
                    comparison := like, age := aim}
def belief : Claim := {age with ground := .religionBelief}
def sex : Claim := {belief with ground := .sex, sexReason := .independent}
def disability : Claim := {belief with ground := .disability, nonDisabledAndOnlyDisabledPreference := .ruledOut}
def offer : Refusal := ⟨reviewed, .england, .established, .established, .established, .absent, .absent⟩
def requirement : Requirement := ⟨false, .established, .established, .ruledOut, .established⟩
def unmet : Requirement := {requirement with actuallyUnmet := .established}
def negative : Requirement := {unmet with negativeForm := true}
def tie : Preference := ⟨.established, .ruledOut, .established, .established, .established, .established⟩
def policy : Preference := {tie with noPreferentialPolicy := .ruledOut}
def weak : Preference := {tie with proportionate := .unverified}

theorem check001 : appointed = ⟨2010, 10, 1, by decide +kernel⟩ := by decide +kernel
theorem check002 : positiveActionFull = ⟨2011, 4, 6, by decide +kernel⟩ := by decide +kernel
theorem check003 : marriageChange = ⟨2014, 3, 13, by decide +kernel⟩ := by decide +kernel
theorem check004 : civilPartnerChange = ⟨2019, 12, 2, by decide +kernel⟩ := by decide +kernel
theorem check005 : maternityChange = ⟨2024, 1, 1, by decide +kernel⟩ := by decide +kernel
theorem check006 : reviewed = ⟨2026, 12, 11, by decide +kernel⟩ := by decide +kernel
theorem check007 : direct age = .justifiedAge := by decide +kernel
theorem check008 : direct {age with age := {aim with reasonablyNecessary := .ruledOut}} = .direct := by decide +kernel
theorem check009 : direct {age with age := {aim with publicInterestObjective := .ruledOut}} = .direct := by decide +kernel
theorem check010 : direct {age with age := {aim with legitimateInContext := .unverified}} = .needEvidence := by decide +kernel
theorem check011 : direct {age with becauseOfGround := .ruledOut} = .noDirectOnThisBasis := by decide +kernel
theorem check012 : direct {age with becauseOfGround := .unverified} = .needEvidence := by decide +kernel
theorem check013 : direct {age with comparison := {like with lessFavourable := .ruledOut}} = .noDirectOnThisBasis := by decide +kernel
theorem check014 : direct {age with comparison := {like with otherMaterialDifference := .established}} = .needComparison := by decide +kernel
theorem check015 : direct belief = .direct := by decide +kernel
theorem check016 : direct {belief with actorShares := .established} = .direct := by decide +kernel
theorem check017 : direct {belief with comparison := {like with hypothetical := true}} = .direct := by decide +kernel
theorem check018 : direct {belief with ground := .genderReassignment} = .direct := by decide +kernel
theorem check019 : direct {belief with ground := .marriage} = .needEvidence := by decide +kernel
theorem check020 : direct {belief with ground := .marriage, becauseOfOwnMarriageOrCivilPartnership := .ruledOut} = .noDirectOnThisBasis := by decide +kernel
theorem check021 : direct {belief with ground := .marriage, becauseOfOwnMarriageOrCivilPartnership := .established} = .direct := by decide +kernel
theorem check022 : direct {belief with ground := .pregnancyMaternity} = .separatePregnancyRoute := by decide +kernel
theorem check023 : direct {belief with ground := .sexualOrientation, comparison := unionContrast} = .direct := by decide +kernel
theorem check024 : direct {belief with comparison := unionContrast} = .needComparison := by decide +kernel
theorem check025 : direct {disability with comparison := abilityContrast} = .needComparison := by decide +kernel
theorem check026 : direct {disability with nonDisabledAndOnlyDisabledPreference := .established} = .noDirectOnThisBasis := by decide +kernel
theorem check027 : direct disability = .direct := by decide +kernel
theorem check028 : direct {belief with ground := .race, segregated := .established, comparison := noLess} = .direct := by decide +kernel
theorem check029 : direct {belief with ground := .race, segregated := .ruledOut, comparison := noLess} = .noDirectOnThisBasis := by decide +kernel
theorem check030 : direct {belief with ground := .race, comparison := noLess} = .needEvidence := by decide +kernel
theorem check031 : direct {sex with sexReason := .manRelyingOnlyOnSpecialTreatment} = .noDirectOnThisBasis := by decide +kernel
theorem check032 : direct {sex with sexReason := .womanMaternityLeaveUnder18} = .separatePregnancyRoute := by decide +kernel
theorem check033 : direct {sex with sexReason := .womanPregnancyOrQualifyingIllness .established} = .separatePregnancyRoute := by decide +kernel
theorem check034 : direct {sex with sexReason := .womanPregnancyOrQualifyingIllness .unverified} = .needEvidence := by decide +kernel
theorem check035 : direct {sex with sexReason := .womanBreastfeeding, becauseOfGround := .ruledOut} = .direct := by decide +kernel
theorem check036 : direct {sex with sexReason := .womanBreastfeeding, comparison := noLess} = .noDirectOnThisBasis := by decide +kernel
theorem check037 : assess offer age = .definitionResult .justifiedAge := by decide +kernel
theorem check038 : assess offer belief = .prohibitedUnder39 := by decide +kernel
theorem check039 : assess {offer with place := .scotland} sex = .prohibitedUnder39 := by decide +kernel
theorem check040 : assess {offer with place := .wales} disability = .prohibitedUnder39 := by decide +kernel
theorem check041 : assess {offer with place := .northernIreland} belief = .outside := by decide +kernel
theorem check042 : assess {offer with day := reviewed.addDays (-1)} belief = .outside := by decide +kernel
theorem check043 : assess {offer with day := reviewed.addDays 1} belief = .outside := by decide +kernel
theorem check044 : assess {offer with otherExceptionsExcluded := .unverified} belief = .unresolved := by decide +kernel
theorem check045 : assess {offer with coveredDomesticEmployment := .ruledOut} belief = .outside := by decide +kernel
theorem check046 : assess {offer with refusalToOffer := .ruledOut} belief = .outside := by decide +kernel
theorem check047 : assess {offer with occupational := .unknown} belief = .unresolved := by decide +kernel
theorem check048 : assess {offer with occupational := .raised requirement} belief = .exceptionApplies := by decide +kernel
theorem check049 : assess {offer with occupational := .raised requirement} sex = .prohibitedUnder39 := by decide +kernel
theorem check050 : assess {offer with occupational := .raised unmet} sex = .exceptionApplies := by decide +kernel
theorem check051 : requirement.shown .marriage = .ruledOut := by decide +kernel
theorem check052 : negative.shown .marriage = .established := by decide +kernel
theorem check053 : negative.shown .genderReassignment = .established := by decide +kernel
theorem check054 : assess {offer with positiveAction := .unknown} belief = .unresolved := by decide +kernel
theorem check055 : assess {offer with positiveAction := .raised tie} belief = .exceptionApplies := by decide +kernel
theorem check056 : assess {offer with positiveAction := .raised policy} belief = .prohibitedUnder39 := by decide +kernel
theorem check057 : assess {offer with positiveAction := .raised weak} belief = .unresolved := by decide +kernel
theorem check058 : Preference.permitted {tie with asQualified := .ruledOut} = .ruledOut := by decide +kernel
theorem check059 : Preference.permitted {tie with disadvantageAndAim := .ruledOut} = .ruledOut := by decide +kernel
theorem check060 : Preference.permitted {tie with disadvantageAndAim := .ruledOut, lowParticipationAndAim := .established} = .established := by decide +kernel

end UKLaw.CheckedEqualityDirect2010
