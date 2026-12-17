import UKLaw.Legislation.OlympicTrading2012

open UKLaw.Legislation.OlympicTrading2012

namespace UKLaw.CheckedOlympicTrading2012

set_option maxHeartbeats 4000000
theorem check01 : london.olympicOpening = ⟨2012, 7, 27, by decide +kernel⟩ := by decide +kernel
theorem check02 : london.paralympicClosing = ⟨2012, 9, 9, by decide +kernel⟩ := by decide +kernel
theorem check03 : begins london = ⟨2012, 6, 29, by decide +kernel⟩ := by decide +kernel
theorem check04 : ends london = ⟨2012, 9, 14, by decide +kernel⟩ := by decide +kernel
theorem check05 : assent = ⟨2012, 5, 1, by decide +kernel⟩ := by decide +kernel
theorem check06 : first = ⟨2012, 7, 22, by decide +kernel⟩ := by decide +kernel
theorem check07 : last = ⟨2012, 9, 9, by decide +kernel⟩ := by decide +kernel
theorem check08 : repeal = ⟨2012, 9, 10, by decide +kernel⟩ := by decide +kernel
theorem check09 : lastNotice = ⟨2012, 7, 9, by decide +kernel⟩ := by decide +kernel
theorem check10 : first.addDays (-1) = ⟨2012, 7, 21, by decide +kernel⟩ := by decide +kernel
theorem check11 : days = 50 := by decide +kernel
theorem check12 : sundays = [⟨2012, 7, 22, by decide +kernel⟩, ⟨2012, 7, 29, by decide +kernel⟩, ⟨2012, 8, 5, by decide +kernel⟩, ⟨2012, 8, 12, by decide +kernel⟩, ⟨2012, 8, 19, by decide +kernel⟩, ⟨2012, 8, 26, by decide +kernel⟩, ⟨2012, 9, 2, by decide +kernel⟩, ⟨2012, 9, 9, by decide +kernel⟩] := by decide +kernel
theorem check13 : sundays.length = 8 := by decide +kernel
theorem check14 : live assent = true := by decide +kernel
theorem check15 : suspended assent = false := by decide +kernel
theorem check16 : live last = true := by decide +kernel
theorem check17 : live repeal = false := by decide +kernel
theorem check18 : suspended (first.addDays (-1)) = false := by decide +kernel
theorem check19 : suspended repeal = false := by decide +kernel
theorem check20 : live (assent.addDays (-1)) = false := by decide +kernel
theorem check21 : live ⟨2026, 12, 11, by decide⟩ = false := by decide +kernel
theorem check22 : openingRelief first .established = .established := by decide +kernel
theorem check23 : openingRelief last .unverified = .unverified := by decide +kernel
theorem check24 : openingRelief first .ruledOut = .ruledOut := by decide +kernel
theorem check25 : openingRelief (first.addDays 1) .established = .ruledOut := by decide +kernel
theorem check26 : openingRelief (first.addDays (-7)) .established = .ruledOut := by decide +kernel
theorem check27 : openingRelief (last.addDays 7) .established = .ruledOut := by decide +kernel
theorem check28 : loadingBar ⟨first, 32399⟩ (loadingSchedule .established .established) .established .ruledOut = .established := by decide +kernel
theorem check29 : loadingBar ⟨first, 32400⟩ (loadingSchedule .established .established) .established .ruledOut = .ruledOut := by decide +kernel
theorem check30 : loadingBar ⟨first, 0⟩ (loadingSchedule .established .established) .established .established = .ruledOut := by decide +kernel
theorem check31 : loadingBar ⟨first, 0⟩ (loadingSchedule .established .established) .established .unverified = .unverified := by decide +kernel
theorem check32 : loadingBar ⟨first, 0⟩ (loadingSchedule .established .ruledOut) .established .ruledOut = .ruledOut := by decide +kernel
theorem check33 : noticeEnd ⟨2012, 4, 30, by decide +kernel⟩ (qualifies ⟨2012, 4, 30, by decide +kernel⟩ .established .established) .ruledOut = none := by decide +kernel
theorem check34 : noticeEnd ⟨2012, 5, 1, by decide +kernel⟩ (qualifies ⟨2012, 5, 1, by decide +kernel⟩ .established .established) .ruledOut = some ⟨2012, 7, 21, by decide +kernel⟩ := by decide +kernel
theorem check35 : noticeEnd ⟨2012, 5, 21, by decide +kernel⟩ (qualifies ⟨2012, 5, 21, by decide +kernel⟩ .established .established) .ruledOut = some ⟨2012, 7, 21, by decide +kernel⟩ := by decide +kernel
theorem check36 : noticeEnd ⟨2012, 5, 22, by decide +kernel⟩ (qualifies ⟨2012, 5, 22, by decide +kernel⟩ .established .established) .ruledOut = some ⟨2012, 7, 22, by decide +kernel⟩ := by decide +kernel
theorem check37 : noticeEnd ⟨2012, 7, 9, by decide +kernel⟩ (qualifies ⟨2012, 7, 9, by decide +kernel⟩ .established .established) .ruledOut = some ⟨2012, 9, 9, by decide +kernel⟩ := by decide +kernel
theorem check38 : noticeEnd ⟨2012, 7, 9, by decide +kernel⟩ (qualifies ⟨2012, 7, 9, by decide +kernel⟩ .established .established) .established = some ⟨2012, 8, 8, by decide +kernel⟩ := by decide +kernel
theorem check39 : noticeEnd ⟨2012, 7, 9, by decide +kernel⟩ (qualifies ⟨2012, 7, 9, by decide +kernel⟩ .established .established) .unverified = none := by decide +kernel
theorem check40 : noticeEnd ⟨2012, 7, 10, by decide +kernel⟩ (qualifies ⟨2012, 7, 10, by decide +kernel⟩ .established .established) .ruledOut = none := by decide +kernel
theorem check41 : qualifies lastNotice .established .unverified = .unverified := by decide +kernel
theorem check42 : qualifies lastNotice .established .ruledOut = .ruledOut := by decide +kernel
theorem check43 : deemedNoticeAtEnd lastNotice .established .established .established = some last := by decide +kernel
theorem check44 : deemedNoticeAtEnd lastNotice .established .established .ruledOut = none := by decide +kernel
theorem check45 : transitionalEnd .established .established .ruledOut = .established := by decide +kernel
theorem check46 : transitionalEnd .established .unverified .ruledOut = .unverified := by decide +kernel
theorem check47 : transitionalEnd .established .established .established = .ruledOut := by decide +kernel

end UKLaw.CheckedOlympicTrading2012
