import UKLaw.Legislation.Flood2010
open UKLaw UKLaw.Legislation.Flood2010
set_option maxHeartbeats 0
example : printedLabel .heavyRain = "a" := by decide +kernel
example : printedLabel .river = "b" := by decide +kernel
example : printedLabel .dam = "c" := by decide +kernel
example : printedLabel .tide = "d" := by decide +kernel
example : printedLabel .groundwater = "e" := by decide +kernel
example : printedLabel .otherOrCombined = "e" := by decide +kernel
example : classify .established (exclusion .established .established .established) = .ruledOut := by decide +kernel
example : classify .established (exclusion .established .established .ruledOut) = .established := by decide +kernel
example : classify .established (exclusion .established .established .unverified) = .unverified := by decide +kernel
example : classify .established (exclusion .established .ruledOut .established) = .ruledOut := by decide +kernel
example : classify .established (exclusion .established .ruledOut .ruledOut) = .ruledOut := by decide +kernel
example : classify .established (exclusion .established .ruledOut .unverified) = .ruledOut := by decide +kernel
example : classify .established (exclusion .established .unverified .established) = .ruledOut := by decide +kernel
example : classify .established (exclusion .established .unverified .ruledOut) = .unverified := by decide +kernel
example : classify .established (exclusion .established .unverified .unverified) = .unverified := by decide +kernel
example : classify .established (exclusion .ruledOut .established .established) = .ruledOut := by decide +kernel
example : classify .established (exclusion .ruledOut .established .ruledOut) = .established := by decide +kernel
example : classify .established (exclusion .ruledOut .established .unverified) = .unverified := by decide +kernel
example : classify .established (exclusion .ruledOut .ruledOut .established) = .ruledOut := by decide +kernel
example : classify .established (exclusion .ruledOut .ruledOut .ruledOut) = .established := by decide +kernel
example : classify .established (exclusion .ruledOut .ruledOut .unverified) = .unverified := by decide +kernel
example : classify .established (exclusion .ruledOut .unverified .established) = .ruledOut := by decide +kernel
example : classify .established (exclusion .ruledOut .unverified .ruledOut) = .established := by decide +kernel
example : classify .established (exclusion .ruledOut .unverified .unverified) = .unverified := by decide +kernel
example : classify .established (exclusion .unverified .established .established) = .ruledOut := by decide +kernel
example : classify .established (exclusion .unverified .established .ruledOut) = .established := by decide +kernel
example : classify .established (exclusion .unverified .established .unverified) = .unverified := by decide +kernel
example : classify .established (exclusion .unverified .ruledOut .established) = .ruledOut := by decide +kernel
example : classify .established (exclusion .unverified .ruledOut .ruledOut) = .unverified := by decide +kernel
example : classify .established (exclusion .unverified .ruledOut .unverified) = .unverified := by decide +kernel
example : classify .established (exclusion .unverified .unverified .established) = .ruledOut := by decide +kernel
example : classify .established (exclusion .unverified .unverified .ruledOut) = .unverified := by decide +kernel
example : classify .established (exclusion .unverified .unverified .unverified) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .established .established .established) = .ruledOut := by decide +kernel
example : classify .ruledOut (exclusion .established .established .ruledOut) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .established .established .unverified) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .established .ruledOut .established) = .ruledOut := by decide +kernel
example : classify .ruledOut (exclusion .established .ruledOut .ruledOut) = .ruledOut := by decide +kernel
example : classify .ruledOut (exclusion .established .ruledOut .unverified) = .ruledOut := by decide +kernel
example : classify .ruledOut (exclusion .established .unverified .established) = .ruledOut := by decide +kernel
example : classify .ruledOut (exclusion .established .unverified .ruledOut) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .established .unverified .unverified) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .ruledOut .established .established) = .ruledOut := by decide +kernel
example : classify .ruledOut (exclusion .ruledOut .established .ruledOut) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .ruledOut .established .unverified) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .ruledOut .ruledOut .established) = .ruledOut := by decide +kernel
example : classify .ruledOut (exclusion .ruledOut .ruledOut .ruledOut) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .ruledOut .ruledOut .unverified) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .ruledOut .unverified .established) = .ruledOut := by decide +kernel
example : classify .ruledOut (exclusion .ruledOut .unverified .ruledOut) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .ruledOut .unverified .unverified) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .unverified .established .established) = .ruledOut := by decide +kernel
example : classify .ruledOut (exclusion .unverified .established .ruledOut) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .unverified .established .unverified) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .unverified .ruledOut .established) = .ruledOut := by decide +kernel
example : classify .ruledOut (exclusion .unverified .ruledOut .ruledOut) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .unverified .ruledOut .unverified) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .unverified .unverified .established) = .ruledOut := by decide +kernel
example : classify .ruledOut (exclusion .unverified .unverified .ruledOut) = .unverified := by decide +kernel
example : classify .ruledOut (exclusion .unverified .unverified .unverified) = .unverified := by decide +kernel
example : classify .unverified (exclusion .established .established .established) = .ruledOut := by decide +kernel
example : classify .unverified (exclusion .established .established .ruledOut) = .unverified := by decide +kernel
example : classify .unverified (exclusion .established .established .unverified) = .unverified := by decide +kernel
example : classify .unverified (exclusion .established .ruledOut .established) = .ruledOut := by decide +kernel
example : classify .unverified (exclusion .established .ruledOut .ruledOut) = .ruledOut := by decide +kernel
example : classify .unverified (exclusion .established .ruledOut .unverified) = .ruledOut := by decide +kernel
example : classify .unverified (exclusion .established .unverified .established) = .ruledOut := by decide +kernel
example : classify .unverified (exclusion .established .unverified .ruledOut) = .unverified := by decide +kernel
example : classify .unverified (exclusion .established .unverified .unverified) = .unverified := by decide +kernel
example : classify .unverified (exclusion .ruledOut .established .established) = .ruledOut := by decide +kernel
example : classify .unverified (exclusion .ruledOut .established .ruledOut) = .unverified := by decide +kernel
example : classify .unverified (exclusion .ruledOut .established .unverified) = .unverified := by decide +kernel
example : classify .unverified (exclusion .ruledOut .ruledOut .established) = .ruledOut := by decide +kernel
example : classify .unverified (exclusion .ruledOut .ruledOut .ruledOut) = .unverified := by decide +kernel
example : classify .unverified (exclusion .ruledOut .ruledOut .unverified) = .unverified := by decide +kernel
example : classify .unverified (exclusion .ruledOut .unverified .established) = .ruledOut := by decide +kernel
example : classify .unverified (exclusion .ruledOut .unverified .ruledOut) = .unverified := by decide +kernel
example : classify .unverified (exclusion .ruledOut .unverified .unverified) = .unverified := by decide +kernel
example : classify .unverified (exclusion .unverified .established .established) = .ruledOut := by decide +kernel
example : classify .unverified (exclusion .unverified .established .ruledOut) = .unverified := by decide +kernel
example : classify .unverified (exclusion .unverified .established .unverified) = .unverified := by decide +kernel
example : classify .unverified (exclusion .unverified .ruledOut .established) = .ruledOut := by decide +kernel
example : classify .unverified (exclusion .unverified .ruledOut .ruledOut) = .unverified := by decide +kernel
example : classify .unverified (exclusion .unverified .ruledOut .unverified) = .unverified := by decide +kernel
example : classify .unverified (exclusion .unverified .unverified .established) = .ruledOut := by decide +kernel
example : classify .unverified (exclusion .unverified .unverified .ruledOut) = .unverified := by decide +kernel
example : classify .unverified (exclusion .unverified .unverified .unverified) = .unverified := by decide +kernel
example : commenced ⟨2010, 8, 31, by decide +kernel⟩ .established .established = .ruledOut := by decide +kernel
example : commenced ⟨2010, 9, 1, by decide +kernel⟩ .established .established = .established := by decide +kernel
example : commenced ⟨2010, 9, 30, by decide +kernel⟩ .established .unverified = .unverified := by decide +kernel
example : commenced ⟨2010, 10, 1, by decide +kernel⟩ .established .ruledOut = .established := by decide +kernel
example : waterMain ⟨.established, .ruledOut, .established, .ruledOut, .ruledOut, .established, .established⟩ = .established := by decide +kernel
example : accessory .established .established .established .ruledOut = .ruledOut := by decide +kernel
example : coastalErosion .established .ruledOut = .ruledOut := by decide +kernel
example : risk .established ⟨.established, .established, .established, .established, .unverified⟩ = .established := by decide +kernel
example : namedConsiderations ⟨.established, .established, .established, .established, .unverified⟩ = .unverified := by decide +kernel
