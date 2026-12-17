import UKLaw.Interpretation.ProvisionAssessment
import UKLaw.Legislation.ReplacementCommencement

open UKLaw.Interpretation.ProvisionAssessment

example : compareWithEdition ⟨2026, 12, 11, by decide +kernel⟩ [⟨2027, 4, 1, by decide +kernel⟩] .displayed false = .dateAndWordingDiffer ∧
    compareWithEdition ⟨2026, 12, 11, by decide +kernel⟩ [⟨2025, 6, 24, by decide +kernel⟩] .prospective false = .dateAndWordingDiffer := by decide +kernel

example : UKLaw.ReplacementCommencementSources.housingSections =
    ["section/50", "section/51", "section/52", "section/53", "section/54", "section/55"] := by decide +kernel
