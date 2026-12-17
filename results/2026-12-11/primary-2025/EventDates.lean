import UKLaw.Legislation.PrimaryCohortEvents
import UKLaw.Interpretation.PrimaryCommencement

open Std.Time UKLaw.PrimaryCohortEvents
open UKLaw.Interpretation.PrimaryCommencement

example : WelshPlanning.amendmentDay ⟨2025, 7, 10, by decide +kernel⟩ (some ⟨2026, 3, 25, by decide +kernel⟩) =
    .established ⟨2026, 3, 25, by decide +kernel⟩ ∧
    WelshPlanning.amendmentDay ⟨2025, 7, 10, by decide +kernel⟩ (some ⟨2026, 3, 25, by decide +kernel⟩) ≠
      .established ⟨2025, 9, 10, by decide +kernel⟩ ∧
    GeneralCemetery.commencementDay ⟨2025, 10, 27, by decide +kernel⟩ {} .ordinary =
      .established ⟨2025, 11, 24, by decide +kernel⟩ ∧
    GeneralCemetery.commencementDay ⟨2025, 10, 27, by decide +kernel⟩ {} .registrationSection =
      .needsEvidence .legislativeIdentity ∧
    GeneralCemetery.commencementDay ⟨2025, 10, 27, by decide +kernel⟩ {} .oldNuisanceOffencesRepeal =
      .needsEvidence .instrumentAuthority ∧
    readTiming .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) =
      .dated .commencement ⟨2026, 2, 18, by decide +kernel⟩ ∧
    readTiming .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) ≠
      .dated .commencement ⟨2026, 12, 18, by decide +kernel⟩ ∧
    compare (⟨2027, 8, 1, by decide +kernel⟩ : PlainDate) ⟨2026, 12, 11, by decide +kernel⟩ = .gt := by decide +kernel
