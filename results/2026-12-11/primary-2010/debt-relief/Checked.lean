import UKLaw.Legislation.DebtReliefScope2010
open UKLaw UKLaw.Legislation.DebtRelief2010 UKLaw.Legislation.DebtRelief2010.Scope

private def state : Entity := ⟨.established, .ruledOut, .ruledOut⟩
private def country : CountryFacts := ⟨.ruledOut, .established, .ruledOut, .ruledOut, .unknown⟩
private def terms : Terms := ⟨.nonCash, .ruledOut, .ruledOut, .unverified, .unverified, .ruledOut⟩
private def debt : Debt :=
  ⟨country, .earlier, terms, state, ⟨.ruledOut, state, .unverified, .unverified⟩, .contested .ruledOut⟩
private def req : Request := ⟨debt, .potential, .debtClaim, .established, .ordinary,
  100, .claim .ruledOut, .timely 33, 33, ⟨.ruledOut, .ruledOut, .ruledOut, .outside⟩, false⟩

set_option maxHeartbeats 0

example : qualifying debt = .established ∧
    qualifying {debt with incurred := .later .established} = .established ∧
    qualifying {debt with incurred := .later .unverified} = .unverified ∧
    qualifying {debt with location := .contested .established} = .ruledOut ∧
    qualifying {debt with location := .ordinary .ruledOut .established} = .ruledOut ∧
    qualifying {debt with terms := {terms with onDeliveryOrProvision := .established}} = .ruledOut ∧
    qualifying {debt with terms := {terms with underOneYear := .established}} = .unverified ∧
    qualifying {debt with terms := {terms with underOneYear := .established, dueMoreThanYearBeforeStart := .established}} = .established := by decide +kernel

example : assess req = some 33 ∧
    assess {req with rate := .initiative 1 4} = none ∧
    assess {req with offer := .timely 32} = none ∧
    assess {req with offer := .noneBefore, process := .enforcementOnly} = some 33 ∧
    assess {req with claim := .judgmentOrAward 5} = none ∧
    assess {req with subject := .ukJudgment .ruledOut, claim := .judgmentOrAward 5} = none ∧
    assess {req with subject := .foreignJudgment, claim := .judgmentOrAward 5} = some 5 ∧
    assess {req with seekingRepayment := true} = none := by decide +kernel

private def savedPayment (t : CivilInstant) : Protection :=
  ⟨.ruledOut, .ruledOut, .established, .paymentOrder (some t)⟩

example : requiresFull (savedPayment ⟨⟨2020, 12, 31, by decide⟩, 82799⟩) = .established ∧
    requiresFull (savedPayment ⟨⟨2020, 12, 31, by decide⟩, 82800⟩) = .ruledOut ∧
    requiresFull ⟨.ruledOut, .ruledOut, .established, .unknown⟩ = .unverified := by decide +kernel
