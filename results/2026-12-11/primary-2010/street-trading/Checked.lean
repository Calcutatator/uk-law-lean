import UKLaw.Legislation.StreetTrading2010

open UKLaw.Legislation.StreetTrading2010

namespace UKLaw.CheckedStreetTrading2010

-- Synthetic examples only. Neither council resolution was supplied.
def clear : Continuity := ⟨.established, .established, .established⟩
def openCase : Continuity := {clear with appliedImmediatelyBefore := .unverified}
def displaced : Continuity := {clear with noDisplacingProvision := .ruledOut}
def adopted : Record := ⟨.adoption, .manchester, .established, .established, some assent⟩
def old : Record := {adopted with madeBy := .bournemouth}
def designation : Record := {adopted with kind := .streetDesignation}
def consent : Record := {adopted with kind := .licenceOrConsent}
def ended : Record := {adopted with remainsInForce := .ruledOut}
def uncertain : Record := {adopted with remainsInForce := .unverified}
def noDate : Record := {adopted with scheduleDay := none}
def futureDate : Record := {adopted with scheduleDay := some (reviewed.addDays 1)}
def city : Review := ⟨.manchester, .manchester, reviewed, clear, [adopted], true, .established⟩
def coast : Review := ⟨.bournemouth, .oldBournemouth, reviewed, clear, [old], true, .established⟩
def paid : Service := ⟨.established, .established, .established, .established⟩

theorem check001 : assent = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
theorem check002 : reorganisation = ⟨2019, 4, 1, by decide +kernel⟩ := by decide +kernel
theorem check003 : reviewed = ⟨2026, 12, 11, by decide +kernel⟩ := by decide +kernel
theorem check004 : application (evidenceAtReview .bournemouth) = .condition .unverified := by decide +kernel
theorem check005 : modification (evidenceAtReview .bournemouth) = .condition .unverified := by decide +kernel
theorem check006 : application (evidenceAtReview .manchester) = .condition .unverified := by decide +kernel
theorem check007 : modification (evidenceAtReview .manchester) = .condition .unverified := by decide +kernel
theorem check008 : council .bournemouth (reorganisation.addDays (-1)) = .bournemouth := by decide +kernel
theorem check009 : council .bournemouth reorganisation = .bcp := by decide +kernel
theorem check010 : council .manchester reorganisation = .manchester := by decide +kernel
theorem check011 : application {city with day := assent.addDays (-1)} = .beforeCommencement := by decide +kernel
theorem check012 : application {city with day := assent} = .condition .established := by decide +kernel
theorem check013 : application {city with day := reviewed.addDays 1} = .beyondReview := by decide +kernel
theorem check014 : application city = .condition .established := by decide +kernel
theorem check015 : modification city = .condition .established := by decide +kernel
theorem check016 : application {city with records := [designation]} = .condition .ruledOut := by decide +kernel
theorem check017 : application {city with records := [designation], complete := false} = .condition .unverified := by decide +kernel
theorem check018 : application {city with records := [designation, adopted], complete := false} = .condition .established := by decide +kernel
theorem check019 : application {city with records := [consent], complete := false} = .condition .unverified := by decide +kernel
theorem check020 : application {city with records := [ended]} = .condition .ruledOut := by decide +kernel
theorem check021 : application {city with records := [uncertain]} = .condition .unverified := by decide +kernel
theorem check022 : application {city with records := [noDate]} = .condition .established := by decide +kernel
theorem check023 : modification {city with records := [noDate]} = .condition .unverified := by decide +kernel
theorem check024 : modification {city with records := [futureDate]} = .condition .ruledOut := by decide +kernel
theorem check025 : application {city with records := [old]} = .condition .ruledOut := by decide +kernel
theorem check026 : application coast = .condition .established := by decide +kernel
theorem check027 : application {coast with transfer := openCase} = .condition .unverified := by decide +kernel
theorem check028 : application {coast with transfer := displaced} = .condition .ruledOut := by decide +kernel
theorem check029 : application {coast with area := .christchurch} = .outsideOriginalArea := by decide +kernel
theorem check030 : application {coast with area := .poole} = .outsideOriginalArea := by decide +kernel
theorem check031 : application {coast with day := reorganisation.addDays (-1), transfer := openCase} = .condition .established := by decide +kernel
theorem check032 : application {coast with localActOtherwiseOperative := .unverified} = .condition .unverified := by decide +kernel
theorem check033 : serviceLimb coast paid = .condition .established := by decide +kernel
theorem check034 : serviceLimb city {paid with forGainOrReward := .ruledOut} = .condition .ruledOut := by decide +kernel
theorem check035 : serviceLimb city {paid with noExclusion := .unverified} = .condition .unverified := by decide +kernel
theorem check036 : serviceLimb (evidenceAtReview .manchester) paid = .condition .unverified := by decide +kernel

end UKLaw.CheckedStreetTrading2010
