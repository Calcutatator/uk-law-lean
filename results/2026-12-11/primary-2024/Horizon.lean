import UKLaw.Legislation.HorizonRedress
import UKLaw.Interpretation.PrimaryCommencement

open Std.Time UKLaw UKLaw.HorizonRedress UKLaw.Interpretation.PrimaryCommencement

example : Act.commencement .parliament = ⟨2024, 5, 24, by decide +kernel⟩ ∧
    readTiming .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) = .dated .commencement (Act.commencement .parliament) ∧
    Act.commencement .scottishParliament = ⟨2024, 6, 14, by decide +kernel⟩ ∧
    readTiming .scottishParliamentAct ⟨2024, 6, 13, by decide +kernel⟩ .commencement (.daysFromAssent 1) = .dated .commencement (Act.commencement .scottishParliament) ∧
    readTiming .parliamentAct ⟨2024, 1, 25, by decide +kernel⟩ .commencement .statutoryDefault = .dated .commencement ⟨2024, 1, 25, by decide +kernel⟩ := by decide +kernel

example : 3 + 39 = 42 ∧
    consideredByCourtOfAppeal ⟨.established, .unverified, .unverified, .unverified⟩ = .established ∧
    compare (⟨2021, 4, 23, by decide +kernel⟩ : PlainDate) (Act.commencement .parliament) = .lt := by decide +kernel

example (quashing alternative : Nat) (h : quashing + alternative = 62)
    (ha : alternative ≤ 1) :
    61 ≤ quashing ∧ quashing ≤ 62 := by omega

example : 64 + 1 + 35 = 100 ∧
    scottishReportDuty ⟨2026, 3, 6, by decide +kernel⟩ = .preparePublishAndLayAsSoonAsReasonablyPracticable ∧
    compare (⟨2026, 3, 6, by decide +kernel⟩ : PlainDate) ⟨2026, 3, 6, by decide +kernel⟩ = .eq := by decide +kernel
