import UKLaw.Legislation.RenewableHeatClosure
import UKLaw.Interpretation.RemovalAuthority

open Std.Time UKLaw UKLaw.Legislation.RenewableHeatClosure UKLaw.Interpretation.RemovalAuthority

def closure : Dates := ⟨⟨2026, 9, 7, by decide +kernel⟩, ⟨2026, 6, 1, by decide +kernel⟩, ⟨2026, 8, 31, by decide +kernel⟩, ⟨2027, 3, 1, by decide +kernel⟩, ⟨2038, 12, 31, by decide +kernel⟩⟩

theorem recordedDaysPrecedeLegalCommencement :
    closure.commences = ⟨2026, 9, 8, by decide +kernel⟩ ∧
    ⟨2026, 9, 7, by decide +kernel⟩ = closure.approval ∧
    ([⟨2026, 9, 7, by decide +kernel⟩, ⟨2026, 9, 7, by decide +kernel⟩, ⟨2026, 9, 7, by decide +kernel⟩] : List PlainDate).all (fun day => day == closure.approval &&
      compareEndingDate (some (.onDay closure.commences)) (some day) == .differentDay) = true := by decide +kernel

theorem enablingActStartedBeforeTheRegulations :
    (⟨2026, 6, 17, by decide +kernel⟩ : PlainDate).addDays 1 = ⟨2026, 6, 18, by decide +kernel⟩ ∧
    compare ((⟨2026, 6, 17, by decide +kernel⟩ : PlainDate).addDays 1) closure.commences = .lt := by decide +kernel

theorem conversionAndRevocationUseDifferentTriggers :
    accreditation closure .established .established .established .ruledOut
      (.payableQuarterEnded ⟨2026, 8, 31, by decide +kernel⟩) = .established (.convertEffective ⟨2026, 9, 1, by decide +kernel⟩) ∧
    accreditation closure .established .ruledOut .unverified .established .unverified =
      .established (.revokeEffective closure.commences) ∧
    accreditation closure .established .unverified .unverified .unverified .unverified =
      .needsEvidence .subjectMatter := by decide +kernel

theorem formerPaymentsNeedPreExistingEntitlementWithoutOverlap :
    savedFormerUse closure ⟨2026, 12, 11, by decide +kernel⟩ (.periodicPayment closure.approval .ruledOut) = .established .part5 ∧
    savedFormerUse closure ⟨2026, 12, 11, by decide +kernel⟩ (.periodicPayment closure.approval .established) = .outsideRule ∧
    savedFormerUse closure ⟨2026, 12, 11, by decide +kernel⟩ (.periodicPayment closure.commences .ruledOut) = .outsideRule := by decide +kernel

theorem formerProcedureSavingsHaveSeparateConditions :
    savedFormerUse closure ⟨2026, 12, 11, by decide +kernel⟩ (.processOwnership closure.approval) = .established .regulation24 ∧
    savedFormerUse closure ⟨2026, 12, 11, by decide +kernel⟩ (.processRelocation closure.commences) = .outsideRule ∧
    savedFormerUse closure ⟨2026, 12, 11, by decide +kernel⟩ (.review closure.approval) = .established .regulation50 ∧
    savedFormerUse closure ⟨2026, 12, 11, by decide +kernel⟩ (.recoverOverpaymentAsDebt .established) = .established .regulation47 ∧
    savedFormerUse closure (closure.savedRulesCease.addDays 1) (.review closure.approval) = .outsideRule := by decide +kernel

example : savesClosureReview closure (closure.expiry.addDays (-1)) (closure.expiry.addDays 1) = .established [38, 39] ∧
    savesClosureReview closure closure.expiry (closure.expiry.addDays 1) = .needsEvidence .endingDate := by decide +kernel
