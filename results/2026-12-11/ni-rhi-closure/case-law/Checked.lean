import UKLaw.Judgments.RenewableHeatAppeals

open Std.Time UKLaw UKLaw.Judgments UKLaw.Judgments.RenewableHeatAppeals

private def fairBalanceHolding : Decision := ⟨.niAppeal, ⟨2023, 2, 21, by decide +kernel⟩, .ratio⟩
private def permissionRefusal : Decision :=
  ⟨.supremeCourt (.ordinaryAppeal .northernIreland), ⟨2023, 7, 4, by decide +kernel⟩, .dispositionOnly⟩

private def samePropertyPoint : Context :=
  { decidingCourt := .niHighCourt, onDay := ⟨2026, 12, 11, by decide +kernel⟩,
    relevance := .established, displacedOnPoint := .ruledOut }

theorem authorityOfHoldingAndPermission :
    authorityAt fairBalanceHolding samePropertyPoint = .binding ∧
    authorityAt permissionRefusal samePropertyPoint = .nonPrecedential ∧
    authorityAt fairBalanceHolding { samePropertyPoint with relevance := .unverified } =
      .needsEvidence .relevantPoint := by decide +kernel

theorem fairBalanceNeedsSeparateEvidence :
    reviewPropertyInterference ⟨.established, .established, .established, .established, .established, .unverified⟩ =
      .needsFairBalanceFinding ∧
    reviewPropertyInterference ⟨.established, .established, .established, .established, .ruledOut, .established⟩ =
      .failsThreshold ∧
    reviewPropertyInterference ⟨.established, .established, .established, .established, .established, .ruledOut⟩ =
      .imposesExcessiveBurden := by decide +kernel
