import UKLaw.Legislation.LondonAppointments2013

open Std.Time UKLaw.Legislation.LondonAppointments2013

namespace UKLaw.CheckedLondonAppointments2013

theorem check01 : ordinaryDay ⟨2013, 12, 18, by decide +kernel⟩ = ⟨2014, 2, 18, by decide +kernel⟩ := by decide +kernel
theorem check02 : route 1 none = .general := by decide +kernel
theorem check03 : route 2 none = .general := by decide +kernel
theorem check04 : route 3 none = .general := by decide +kernel
theorem check05 : route 4 none = .splitSection := by decide +kernel
theorem check06 : route 5 none = .sectionFive := by decide +kernel
theorem check07 : route 6 none = .general := by decide +kernel
theorem check08 : route 7 none = .skips := by decide +kernel
theorem check09 : route 8 none = .skips := by decide +kernel
theorem check10 : route 9 none = .skips := by decide +kernel
theorem check11 : route 10 none = .skips := by decide +kernel
theorem check12 : route 11 none = .skips := by decide +kernel
theorem check13 : route 12 none = .skips := by decide +kernel
theorem check14 : route 13 none = .skips := by decide +kernel
theorem check15 : route 14 none = .skips := by decide +kernel
theorem check16 : route 15 none = .general := by decide +kernel
theorem check17 : route 16 none = .general := by decide +kernel
theorem check18 : route 17 none = .general := by decide +kernel
theorem check19 : route 18 none = .general := by decide +kernel
theorem check20 : route 19 none = .general := by decide +kernel
theorem check21 : route 20 none = .general := by decide +kernel
theorem check22 : route 4 (some 1) = .attachment := by decide +kernel
theorem check23 : route 4 (some 2) = .attachment := by decide +kernel
theorem check24 : route 4 (some 3) = .attachment := by decide +kernel
theorem check25 : route 4 (some 4) = .attachment := by decide +kernel
theorem check26 : route 4 (some 5) = .attachment := by decide +kernel
theorem check27 : route 4 (some 6) = .attachment := by decide +kernel
theorem check28 : route 4 (some 7) = .attachment := by decide +kernel
theorem check29 : route 4 (some 8) = .attachment := by decide +kernel
theorem check30 : route 4 (some 9) = .attachment := by decide +kernel
theorem check31 : route 4 (some 10) = .attachment := by decide +kernel
theorem check32 : route 4 (some 11) = .attachment := by decide +kernel
theorem check33 : route 4 (some 12) = .attachment := by decide +kernel
theorem check34 : route 4 (some 13) = .general := by decide +kernel
theorem check35 : route 4 (some 14) = .attachment := by decide +kernel
theorem check36 : route 4 (some 15) = .attachment := by decide +kernel
theorem check37 : clearNoticeInterval ⟨2016, 1, 29, by decide +kernel⟩ ⟨2016, 4, 1, by decide +kernel⟩ = true := by decide +kernel
theorem check38 : assess .tflHighways .attachment ⟨.tflHighways, .attachment, ⟨2016, 1, 29, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, none, false, false⟩ = .missingDecision := by decide +kernel
theorem check39 : assess .barnet .attachment ⟨.tflHighways, .attachment, ⟨2016, 1, 29, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, none, false, false⟩ = .noMatchingNotice := by decide +kernel
theorem check40 : clearNoticeInterval ⟨2016, 12, 12, by decide +kernel⟩ ⟨2017, 1, 16, by decide +kernel⟩ = true := by decide +kernel
theorem check41 : assess .hackney .attachment ⟨.hackney, .attachment, ⟨2016, 12, 12, by decide +kernel⟩, ⟨2017, 1, 16, by decide +kernel⟩, some ⟨2017, 1, 15, by decide +kernel⟩, false, false⟩ = .conflictingDays := by decide +kernel
theorem check42 : assess .barnet .attachment ⟨.hackney, .attachment, ⟨2016, 12, 12, by decide +kernel⟩, ⟨2017, 1, 16, by decide +kernel⟩, some ⟨2017, 1, 15, by decide +kernel⟩, false, false⟩ = .noMatchingNotice := by decide +kernel
theorem check43 : assess .hackney .sectionFive ⟨.hackney, .sectionFive, ⟨2016, 12, 12, by decide +kernel⟩, ⟨2017, 1, 16, by decide +kernel⟩, some ⟨2017, 1, 15, by decide +kernel⟩, false, false⟩ = .conflictingDays := by decide +kernel
theorem check44 : assess .barnet .sectionFive ⟨.hackney, .sectionFive, ⟨2016, 12, 12, by decide +kernel⟩, ⟨2017, 1, 16, by decide +kernel⟩, some ⟨2017, 1, 15, by decide +kernel⟩, false, false⟩ = .noMatchingNotice := by decide +kernel
theorem check45 : clearNoticeInterval ⟨2023, 10, 5, by decide +kernel⟩ ⟨2023, 11, 6, by decide +kernel⟩ = true := by decide +kernel
theorem check46 : assess .barnet .skips ⟨.barnet, .skips, ⟨2023, 10, 5, by decide +kernel⟩, ⟨2023, 11, 6, by decide +kernel⟩, some ⟨2023, 11, 6, by decide +kernel⟩, false, false⟩ = .missingLocalNotice := by decide +kernel
theorem check47 : assess .hackney .skips ⟨.barnet, .skips, ⟨2023, 10, 5, by decide +kernel⟩, ⟨2023, 11, 6, by decide +kernel⟩, some ⟨2023, 11, 6, by decide +kernel⟩, false, false⟩ = .noMatchingNotice := by decide +kernel

-- Hypothetical boundary and evidence tests only. No local commencement is inferred.
theorem check48 : clearNoticeInterval ⟨2016, 12, 12, by decide +kernel⟩ ⟨2017, 1, 12, by decide +kernel⟩ = false := by decide +kernel
theorem check49 : clearNoticeInterval ⟨2016, 12, 12, by decide +kernel⟩ ⟨2017, 1, 13, by decide +kernel⟩ = true := by decide +kernel
theorem check50 : assess .hackney .attachment ⟨.hackney, .attachment, ⟨2016, 12, 12, by decide +kernel⟩, ⟨2017, 1, 16, by decide +kernel⟩, some ⟨2017, 1, 16, by decide +kernel⟩, false, true⟩ = .missingLocalNotice := by decide +kernel
theorem check51 : assess .hackney .attachment ⟨.hackney, .attachment, ⟨2016, 12, 12, by decide +kernel⟩, ⟨2017, 1, 16, by decide +kernel⟩, some ⟨2017, 1, 16, by decide +kernel⟩, true, false⟩ = .missingCode := by decide +kernel
theorem check52 : assess .hackney .attachment ⟨.hackney, .attachment, ⟨2016, 12, 12, by decide +kernel⟩, ⟨2017, 1, 16, by decide +kernel⟩, some ⟨2017, 1, 16, by decide +kernel⟩, true, true⟩ = .supported ⟨2017, 1, 16, by decide +kernel⟩ := by decide +kernel
theorem check53 : assess .hackney .sectionFive ⟨.hackney, .sectionFive, ⟨2016, 12, 12, by decide +kernel⟩, ⟨2017, 1, 16, by decide +kernel⟩, some ⟨2017, 1, 16, by decide +kernel⟩, true, false⟩ = .supported ⟨2017, 1, 16, by decide +kernel⟩ := by decide +kernel

end UKLaw.CheckedLondonAppointments2013
