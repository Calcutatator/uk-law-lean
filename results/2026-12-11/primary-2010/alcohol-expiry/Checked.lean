import UKLaw.Legislation.AlcoholExpiry2010

open UKLaw.Legislation UKLaw.Legislation.AlcoholExpiry2010

namespace UKLaw.CheckedAlcoholExpiry2010

-- Synthetic controls for an imaginary section 99 commencing in full on 1 June 2013.
def hypothetical : References := ⟨some 99, some 99⟩
def fictitious (n : Nat) : Option Std.Time.PlainDate :=
  if n == 99 then some ⟨2013,6,1,by decide⟩ else none
def five : Std.Time.PlainDate := ⟨2018,5,31,by decide⟩
def closeDay : Std.Time.PlainDate := ⟨2019,5,31,by decide⟩
def approved (day : Std.Time.PlainDate) : Order :=
  ⟨.continuation, day, .established, .established, .established⟩
def decideExpiry := expiry hypothetical fictitious

theorem check001 : printed.amending = none := by decide +kernel
theorem check002 : printed.clock = none := by decide +kernel
theorem check003 : periods printed fictitious = none := by decide +kernel
theorem check004 : listed = [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 11, 11, 11, 11, 11, 11, 12, 13, 14, 15, 16] := by decide +kernel
theorem check005 : listed.contains 1 = false := by decide +kernel
theorem check006 : assent = ⟨2010, 12, 15, by decide +kernel⟩ := by decide +kernel
theorem check007 : ScottishMinimumPrice2012.assent = ⟨2012, 6, 29, by decide +kernel⟩ := by decide +kernel
theorem check008 : ScottishMinimumPrice2012.orderPowers = ⟨2017, 12, 6, by decide +kernel⟩ := by decide +kernel
theorem check009 : ScottishMinimumPrice2012.full = ⟨2018, 5, 1, by decide +kernel⟩ := by decide +kernel
theorem check010 : ScottishMinimumPrice2012.through = ⟨2026, 12, 11, by decide +kernel⟩ := by decide +kernel
theorem check011 : history (assent.addDays (-1)) = .beforeAssent := by decide +kernel
theorem check012 : history assent = .noAppointmentFound := by decide +kernel
theorem check013 : history ⟨2011, 10, 1, by decide +kernel⟩ = .noAppointmentFound := by decide +kernel
theorem check014 : history ScottishMinimumPrice2012.assent = .noAppointmentFound := by decide +kernel
theorem check015 : history ScottishMinimumPrice2012.orderPowers = .noAppointmentFound := by decide +kernel
theorem check016 : history ⟨2018, 4, 30, by decide +kernel⟩ = .noAppointmentFound := by decide +kernel
theorem check017 : history ⟨2018, 5, 1, by decide +kernel⟩ = .repealed := by decide +kernel
theorem check018 : history ⟨2026, 12, 11, by decide +kernel⟩ = .repealed := by decide +kernel
theorem check019 : history (ScottishMinimumPrice2012.through.addDays 1) = .outsideReview := by decide +kernel
theorem check020 : expiry printed fictitious [] true closeDay = .noIdentifiableExpiry := by decide +kernel
theorem check021 : periods hypothetical (fun _ => none) = none := by decide +kernel
theorem check022 : periods hypothetical fictitious = some ⟨99, five, closeDay⟩ := by decide +kernel
theorem check023 : decideExpiry [] true (closeDay.addDays (-1)) = .periodOpen := by decide +kernel
theorem check024 : decideExpiry [] true closeDay = .expired 99 := by decide +kernel
theorem check025 : decideExpiry [] false closeDay = .unresolved := by decide +kernel
theorem check026 : decideExpiry [approved five] true closeDay = .expired 99 := by decide +kernel
theorem check027 : decideExpiry [approved (five.addDays 1)] true closeDay = .continued := by decide +kernel
theorem check028 : decideExpiry [approved closeDay] true closeDay = .continued := by decide +kernel
theorem check029 : decideExpiry [approved (closeDay.addDays 1)] true closeDay = .expired 99 := by decide +kernel
theorem check030 : decideExpiry [{approved closeDay with draftLaid := .ruledOut}] true closeDay = .expired 99 := by decide +kernel
theorem check031 : decideExpiry [{approved closeDay with draftApproved := .unverified}] true closeDay = .unresolved := by decide +kernel
theorem check032 : decideExpiry [{approved closeDay with purpose := .consequential}] true closeDay = .expired 99 := by decide +kernel

end UKLaw.CheckedAlcoholExpiry2010
