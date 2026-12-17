import UKLaw.Legislation.FinanceAppointments2009

open UKLaw.Legislation.FinanceAppointments2009
open UKLaw
open Std.Time

private def yes := Finding.established
private def no := Finding.ruledOut
private def unknown := Finding.unverified

example : passed .atedReturns = ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
example : appointed .atedReturns = ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
example : purpose .atedReturns = .ated := by decide +kernel
example : before (appointed .atedReturns) (passed .atedReturns) = false := by decide +kernel
example : reportedTargets .atedReturns = [.filing 1, .filing 2, .filing 3, .filing 4, .filing 5, .filing 6, .filing 7, .filing 8, .filing 9, .filing 10, .filing 11, .filing 12, .filing 13, .filing 14, .filing 15, .filing 16, .filing 17, .filing 18, .filing 19, .filing 20, .filing 21, .filing 22, .filing 23, .filing 24, .filing 25, .filing 26, .filing 27] := by decide +kernel
example : (reportedTargets .atedReturns).map (fun t => scope .atedReturns t .ated) = [.purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly] := by decide +kernel
example : passed .atedPayments = ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
example : appointed .atedPayments = ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
example : purpose .atedPayments = .ated := by decide +kernel
example : before (appointed .atedPayments) (passed .atedPayments) = false := by decide +kernel
example : reportedTargets .atedPayments = [.payment 1, .payment 2, .payment 3, .payment 4, .payment 5, .payment 6, .payment 7, .payment 8, .payment 9, .payment 10, .payment 11, .payment 12, .payment 13, .payment 14, .payment 15, .payment 16, .payment 17, .payment 18] := by decide +kernel
example : (reportedTargets .atedPayments).map (fun t => scope .atedPayments t .ated) = [.purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly] := by decide +kernel
example : passed .apprenticeship = ⟨2016, 9, 15, by decide +kernel⟩ := by decide +kernel
example : appointed .apprenticeship = ⟨2016, 9, 15, by decide +kernel⟩ := by decide +kernel
example : purpose .apprenticeship = .levy := by decide +kernel
example : before (appointed .apprenticeship) (passed .apprenticeship) = false := by decide +kernel
example : reportedTargets .apprenticeship = [.payment 1, .payment 2, .payment 3, .payment 4, .payment 5, .payment 6, .payment 7, .payment 8, .payment 9, .payment 10, .payment 11, .payment 12, .payment 13, .payment 14, .payment 15, .payment 16, .payment 17, .payment 18] := by decide +kernel
example : (reportedTargets .apprenticeship).map (fun t => scope .apprenticeship t .levy) = [.purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly] := by decide +kernel
example : passed .penaltyInterest = ⟨2019, 2, 12, by decide +kernel⟩ := by decide +kernel
example : appointed .penaltyInterest = ⟨2014, 5, 6, by decide +kernel⟩ := by decide +kernel
example : purpose .penaltyInterest = .specifiedPenalties := by decide +kernel
example : before (appointed .penaltyInterest) (passed .penaltyInterest) = true := by decide +kernel
example : reportedTargets .penaltyInterest = [.section101] := by decide +kernel
example : (reportedTargets .penaltyInterest).map (fun t => scope .penaltyInterest t .specifiedPenalties) = [.purposeOnly] := by decide +kernel
example : passed .landReturns = ⟨2019, 2, 12, by decide +kernel⟩ := by decide +kernel
example : appointed .landReturns = ⟨2019, 2, 12, by decide +kernel⟩ := by decide +kernel
example : purpose .landReturns = .scheduleTwoReturns := by decide +kernel
example : before (appointed .landReturns) (passed .landReturns) = false := by decide +kernel
example : reportedTargets .landReturns = [.filing 1, .filing 2, .filing 3, .filing 4, .filing 5, .filing 6, .filing 7, .filing 8, .filing 9, .filing 10, .filing 11, .filing 12, .filing 13, .filing 14, .filing 15, .filing 16, .filing 17, .filing 18, .filing 19, .filing 20, .filing 21, .filing 22, .filing 23, .filing 24, .filing 25, .filing 26, .filing 27] := by decide +kernel
example : (reportedTargets .landReturns).map (fun t => scope .landReturns t .scheduleTwoReturns) = [.purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly] := by decide +kernel
example : passed .landPayments = ⟨2019, 2, 12, by decide +kernel⟩ := by decide +kernel
example : appointed .landPayments = ⟨2019, 2, 12, by decide +kernel⟩ := by decide +kernel
example : purpose .landPayments = .scheduleTwoReturns := by decide +kernel
example : before (appointed .landPayments) (passed .landPayments) = false := by decide +kernel
example : reportedTargets .landPayments = [.payment 1, .payment 2, .payment 3, .payment 4, .payment 5, .payment 6, .payment 7, .payment 8, .payment 9, .payment 10, .payment 11, .payment 12, .payment 13, .payment 14, .payment 15, .payment 16, .payment 17, .payment 18] := by decide +kernel
example : (reportedTargets .landPayments).map (fun t => scope .landPayments t .scheduleTwoReturns) = [.purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly, .purposeOnly] := by decide +kernel
example : passed .landInterest = ⟨2019, 2, 12, by decide +kernel⟩ := by decide +kernel
example : appointed .landInterest = ⟨2019, 4, 6, by decide +kernel⟩ := by decide +kernel
example : purpose .landInterest = .scheduleTwoAmounts := by decide +kernel
example : before (appointed .landInterest) (passed .landInterest) = false := by decide +kernel
example : reportedTargets .landInterest = [.section101, .section102, .section103] := by decide +kernel
example : (reportedTargets .landInterest).map (fun t => scope .landInterest t .scheduleTwoAmounts) = [.purposeOnly, .purposeOnly, .purposeOnly] := by decide +kernel
example : passed .intermediary = ⟨2020, 7, 22, by decide +kernel⟩ := by decide +kernel
example : appointed .intermediary = ⟨2021, 4, 6, by decide +kernel⟩ := by decide +kernel
example : purpose .intermediary = .recovery688AA := by decide +kernel
example : before (appointed .intermediary) (passed .intermediary) = false := by decide +kernel
example : reportedTargets .intermediary = [.section101, .section102, .section103, .schedule53, .schedule54] := by decide +kernel
example : (reportedTargets .intermediary).map (fun t => scope .intermediary t .recovery688AA) = [.purposeOnly, .purposeOnly, .purposeOnly, .associatedSchedule, .associatedSchedule] := by decide +kernel
example : passed .protection = ⟨2022, 2, 24, by decide +kernel⟩ := by decide +kernel
example : appointed .protection = ⟨2021, 4, 6, by decide +kernel⟩ := by decide +kernel
example : purpose .protection = .businessProtection := by decide +kernel
example : before (appointed .protection) (passed .protection) = true := by decide +kernel
example : reportedTargets .protection = [.section101, .section102, .section103, .schedule53, .schedule54] := by decide +kernel
example : (reportedTargets .protection).map (fun t => scope .protection t .businessProtection) = [.purposeOnly, .purposeOnly, .purposeOnly, .associatedSchedule, .associatedSchedule] := by decide +kernel

private def routes : List Authority := [.atedReturns, .atedPayments, .apprenticeship, .penaltyInterest, .landReturns, .landPayments, .landInterest, .intermediary, .protection]
private def observed := routes.flatMap fun a => (reportedTargets a).map fun t =>
  (t, scope a t (purpose a), before (appointed a) (passed a))
example : observed.length = 122 := by decide +kernel
example : (observed.map Prod.fst).eraseDups.length = 50 := by decide +kernel
example : (observed.filter (fun r => r.2.1 == .purposeOnly)).length = 118 := by decide +kernel
example : (observed.filter (fun r => r.2.1 == .associatedSchedule)).length = 4 := by decide +kernel
example : (observed.filter (fun r => r.2.2)).length = 6 := by decide +kernel
example : (observed.filter (fun r => r.2.1 == .whole)).length = 0 := by decide +kernel
example : (observed.filter (fun r => r.2.1 == .noRecord)).length = 0 := by decide +kernel
example : scope .apprenticeship (.filing 1) .levy = .noRecord := by decide +kernel
example : scope .penaltyInterest .section102 .specifiedPenalties = .noRecord := by decide +kernel
example : scope .landPayments (.payment 3) .scheduleTwoAmounts = .noRecord := by decide +kernel
example : scope .landInterest .schedule53 .scheduleTwoAmounts = .noRecord := by decide +kernel
example : scope .intermediary .schedule53 .recovery688AA = .associatedSchedule := by decide +kernel
example : scope .protection .section101 .recovery688AA = .noRecord := by decide +kernel
example : available .penaltyInterest .section101 .specifiedPenalties (appointed .penaltyInterest) (appointed .penaltyInterest) yes = unknown := by decide +kernel
example : available .penaltyInterest .section101 .specifiedPenalties review (appointed .penaltyInterest) yes = yes := by decide +kernel
example : available .intermediary .section102 .recovery688AA review (appointed .intermediary) unknown = unknown := by decide +kernel
example : specified (.filing55 4 yes) = yes := by decide +kernel
example : specified (.filing55 5 yes) = no := by decide +kernel
example : specified (.filing55 4 unknown) = unknown := by decide +kernel
example : specified (.payment56 2 4) = no := by decide +kernel
example : specified (.payment56 2 5) = yes := by decide +kernel
example : specified (.payment56 4 8) = yes := by decide +kernel
example : specified (.payment56 4 9) = no := by decide +kernel
example : specified (.payment56 3 6) = no := by decide +kernel
example : specified (.finance2014 208 no) = no := by decide +kernel
example : specified (.finance2014 226 yes) = yes := by decide +kernel
example : specified (.finance2014 210 yes) = no := by decide +kernel
example : apprenticeshipYear ⟨2017, 4, 6, by decide +kernel⟩ = true := by decide +kernel
example : apprenticeshipYear (appointed .apprenticeship) = false := by decide +kernel
example : landDisposal ⟨2019, 4, 5, by decide +kernel⟩ yes yes no no yes = no := by decide +kernel
example : landDisposal ⟨2019, 4, 6, by decide +kernel⟩ yes yes no no yes = yes := by decide +kernel
example : landDisposal ⟨2020, 4, 5, by decide +kernel⟩ yes no yes yes yes = no := by decide +kernel
example : landDisposal ⟨2020, 4, 6, by decide +kernel⟩ yes no yes yes yes = yes := by decide +kernel
example : landDisposal ⟨2020, 4, 6, by decide +kernel⟩ yes no yes yes no = no := by decide +kernel
example : landDisposal ⟨2020, 4, 6, by decide +kernel⟩ yes no no yes yes = no := by decide +kernel
example : landFilingItem yes = no ∧ landFilingItem unknown = unknown := by decide +kernel
example : landPaymentItem yes no = no := by decide +kernel
example : disregard (appointed .intermediary) yes yes yes = yes := by decide +kernel
example : disregard (appointed .intermediary) no yes yes = no := by decide +kernel
example : disregard (appointed .intermediary) yes yes unknown = unknown := by decide +kernel
example : rateRoute ⟨yes, yes, yes, no⟩ = yes := by decide +kernel
example : rateRoute ⟨yes, no, yes, no⟩ = no := by decide +kernel
example : rateRoute ⟨yes, yes, yes, unknown⟩ = unknown := by decide +kernel
example : review = ⟨2026, 12, 11, by decide +kernel⟩ := by decide +kernel
example : first = ⟨2022, 1, 28, by decide +kernel⟩ := by decide +kernel
example : oldEnd = ⟨2023, 1, 28, by decide +kernel⟩ := by decide +kernel
example : extendedEnd = ⟨2024, 4, 30, by decide +kernel⟩ := by decide +kernel
example : ceiling = ⟨2025, 1, 29, by decide +kernel⟩ := by decide +kernel
example : operative = ⟨2023, 1, 5, by decide +kernel⟩ := by decide +kernel
example : permittedExtension ⟨2022, 12, 13, by decide +kernel⟩ oldEnd extendedEnd = true := by decide +kernel
example : permittedExtension oldEnd oldEnd extendedEnd = false := by decide +kernel
example : permittedExtension operative oldEnd ceiling = false := by decide +kernel
example : endAt (operative.addDays (-1)) = oldEnd ∧ endAt operative = extendedEnd := by decide +kernel
example : inWindow review (first.addDays (-1)) = no ∧ inWindow review first = yes := by decide +kernel
example : inWindow review oldEnd = yes ∧ inWindow review (extendedEnd.addDays (-1)) = yes := by decide +kernel
example : inWindow review extendedEnd = no ∧ inWindow first first = unknown := by decide +kernel
example : threshold = 10000000000 := by decide +kernel
example : grossTax40 8000000000 * 10000 = 8000000000 * (100 - 10) * 75 * 40 := by decide +kernel

private def qualified : Disqualification := ⟨yes, no, yes, no, no, yes, yes, no, yes, yes, no⟩
private def asset : Asset := ⟨7500000000, 8000000000, none⟩
private def dates : ReturnDates := ⟨⟨2021, 6, 1, by decide +kernel⟩, first, ⟨2022, 3, 1, by decide +kernel⟩⟩
private def returnDay : PlainDate := ⟨2022, 3, 30, by decide +kernel⟩
private def paymentDay : PlainDate := ⟨2022, 4, 15, by decide +kernel⟩
example : underlying asset = some 8000000000 := by decide +kernel
example : underlying {asset with useSharePence := some 6000000000} = some 6000000000 := by decide +kernel
example : underlying {asset with useSharePence := some 8000000001} = none := by decide +kernel
example : principal review first qualified asset [2000000000] yes = no := by decide +kernel
example : principal review first qualified asset [2000000001] yes = yes := by decide +kernel
example : principal review first qualified asset [2000000000] unknown = unknown := by decide +kernel
example : principal review first {qualified with knewOrOught := no} asset [2000000001] yes = no := by decide +kernel
example : grossCharge40 review first qualified asset [2000000001] yes = some 216000000000 := by decide +kernel
example : grossCharge40 review extendedEnd qualified asset [2000000001] yes = none := by decide +kernel
example : dates.anchor = dates.thresholdDay := by decide +kernel
example : dates.lastOrdinaryDay = returnDay ∧ dates.paymentDay = paymentDay := by decide +kernel
example : ReturnDates.anchor {dates with thresholdDay := first} = passed .protection := by decide +kernel
example : deliveryPermitted dates returnDay = yes := by decide +kernel
example : deliveryPermitted dates ⟨2025, 6, 1, by decide +kernel⟩ = no := by decide +kernel
example : ordinaryLateStart dates review returnDay yes yes yes = some paymentDay := by decide +kernel
example : ordinaryLateStart dates review returnDay yes yes unknown = none := by decide +kernel
example : ordinaryLateStart dates returnDay returnDay yes yes yes = none := by decide +kernel
example : lateInterest ⟨yes, paymentDay, true, no, .setOff paymentDay⟩ = no := by decide +kernel
example : lateInterest ⟨yes, paymentDay, true, no, .payment (paymentDay.addDays 1)⟩ = yes := by decide +kernel
example : lateInterest ⟨yes, paymentDay, false, yes, .payment (paymentDay.addDays 1)⟩ = no := by decide +kernel
