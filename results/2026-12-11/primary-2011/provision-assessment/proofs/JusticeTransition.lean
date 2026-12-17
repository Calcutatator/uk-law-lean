import UKLaw.Legislation.JusticeCommencement2011
open UKLaw.Legislation.JusticeCommencement2011

example : firstStart .paragraph5 (some appointedDay) = some ⟨2011, 5, 5, by decide +kernel⟩ := by decide +kernel
example : firstStart .section109 (some appointedDay) = some ⟨2011, 5, 5, by decide +kernel⟩ := by decide +kernel
example : firstStart .section54 (some appointedDay) = some ⟨2011, 7, 5, by decide +kernel⟩ := by decide +kernel
example : firstStart .section54 none = none := by decide +kernel
example : timing (some assent) (some (appointedDay.addDays (-1))) = .earlierFailureExcluded := by decide +kernel
example : timing (some assent) (some appointedDay) = .priorReleaseCovered := by decide +kernel
example : timing (some appointedDay) (some appointedDay) = .outsidePriorReleaseRule := by decide +kernel
example : timing (some appointedDay) (some assent) = .insufficientEvidence := by decide +kernel
example : timing none (some appointedDay) = .insufficientEvidence := by decide +kernel
