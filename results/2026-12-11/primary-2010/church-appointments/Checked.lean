import UKLaw.Legislation.ChurchAppointments2010

open UKLaw.Legislation.ChurchAppointments2010

namespace UKLaw.CheckedChurchAppointments2010

theorem check001 : first = ⟨2010, 6, 1, by decide +kernel⟩ := by decide +kernel
theorem check002 : remainder = ⟨2010, 6, 11, by decide +kernel⟩ := by decide +kernel
theorem check003 : july = ⟨2010, 7, 1, by decide +kernel⟩ := by decide +kernel
theorem check004 : september = ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check005 : january = ⟨2011, 1, 1, by decide +kernel⟩ := by decide +kernel
theorem check006 : repeal = ⟨2014, 5, 19, by decide +kernel⟩ := by decide +kernel
theorem check007 : chancellorCutoff = ⟨1995, 3, 31, by decide +kernel⟩ := by decide +kernel
theorem check008 : appointment (.firstSchedule 1) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check009 : appointment (.firstSchedule 10) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check010 : appointment (.firstSchedule 2) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check011 : appointment (.firstSchedule 3) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check012 : appointment (.firstSchedule 4) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check013 : appointment (.firstSchedule 5) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check014 : appointment (.firstSchedule 6) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check015 : appointment (.firstSchedule 7) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check016 : appointment (.firstSchedule 8) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check017 : appointment (.firstSchedule 9) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check018 : appointment (.secondSchedule) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check019 : appointment (.misc 1) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check020 : appointment (.cathedrals 1) = .named ⟨2010, 7, 1, by decide +kernel⟩ := by decide +kernel
theorem check021 : appointment (.cathedrals 3) = .named ⟨2010, 7, 1, by decide +kernel⟩ := by decide +kernel
theorem check022 : appointment (.cathedrals 2) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check023 : appointment (.misc 11) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check024 : appointment (.misc 12) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check025 : appointment (.misc 13) = .named ⟨2010, 7, 1, by decide +kernel⟩ := by decide +kernel
theorem check026 : appointment (.misc 2) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check027 : appointment (.misc 3) = .named ⟨2010, 7, 1, by decide +kernel⟩ := by decide +kernel
theorem check028 : appointment (.misc 4) = .named ⟨2010, 7, 1, by decide +kernel⟩ := by decide +kernel
theorem check029 : appointment (.misc 5) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check030 : appointment (.misc 6) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check031 : appointment (.misc 7) = .named ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
theorem check032 : appointment (.misc 9) = .named ⟨2010, 7, 1, by decide +kernel⟩ := by decide +kernel
theorem check033 : appointment (.vacancy 1) = .named ⟨2010, 6, 1, by decide +kernel⟩ := by decide +kernel
theorem check034 : appointment (.vacancy 2) = .named ⟨2011, 1, 1, by decide +kernel⟩ := by decide +kernel
theorem check035 : appointment (.vacancy 3) = .named ⟨2010, 6, 1, by decide +kernel⟩ := by decide +kernel
theorem check036 : appointment (.vacancy 4) = .remainingOnly ⟨2010, 6, 11, by decide +kernel⟩ := by decide +kernel
theorem check037 : appointment (.benefices 1) = .named ⟨2011, 1, 1, by decide +kernel⟩ := by decide +kernel
theorem check038 : appointment (.benefices 2) = .named ⟨2011, 1, 1, by decide +kernel⟩ := by decide +kernel
theorem check039 : appointment (.misc 8) = .omittedFromSchedules := by decide +kernel
theorem check040 : appointment (.misc 10) = .split := by decide +kernel
theorem check041 : appointment (.misc 14) = .invalid := by decide +kernel
theorem check042 : appointment (.firstSchedule 0) = .invalid := by decide +kernel
theorem check043 : appointment (.firstSchedule 11) = .invalid := by decide +kernel
theorem check044 : appointment (.vacancy 5) = .invalid := by decide +kernel
theorem check045 : appointment (.benefices 3) = .invalid := by decide +kernel
theorem check046 : newlyAppointed (appointment (.vacancy 4)) .ruledOut = some remainder := by decide +kernel
theorem check047 : newlyAppointed (appointment (.vacancy 4)) .established = none := by decide +kernel
theorem check048 : newlyAppointed (appointment (.vacancy 4)) .unverified = none := by decide +kernel
theorem check049 : remainder ≠ ⟨2010, 6, 10, by decide +kernel⟩ := by decide +kernel
theorem check050 : extent (.misc 8) .isleOfMan = .express := by decide +kernel
theorem check051 : extent (.misc 8) .channelIslands = .excluded := by decide +kernel
theorem check052 : extent (.cathedrals 2) .channelIslands = .excluded := by decide +kernel
theorem check053 : extent (.misc 3) .isleOfMan = .requiresLocalInstrument := by decide +kernel
theorem check054 : extent (.vacancy 1) .isleOfMan = .express := by decide +kernel
theorem check055 : extent (.vacancy 2) .isleOfMan = .requiresLocalInstrument := by decide +kernel
theorem check056 : extent (.benefices 1) .channelIslands = .requiresLocalInstrument := by decide +kernel
theorem check057 : extent (.benefices 1) .provincesExceptIslands = .express := by decide +kernel
theorem check058 : extent (.benefices 1) .outside = .excluded := by decide +kernel
theorem check059 : repealOfEightRecorded (repeal.addDays (-1)) = false := by decide +kernel
theorem check060 : repealOfEightRecorded repeal = true := by decide +kernel
theorem check061 : chancellorInWindow (chancellorCutoff.addDays (-1)) = false := by decide +kernel
theorem check062 : chancellorInWindow chancellorCutoff = true := by decide +kernel
theorem check063 : giftConstruction (july.addDays (-1)) .established .established = .ruledOut := by decide +kernel
theorem check064 : giftConstruction july .established .established = .established := by decide +kernel
theorem check065 : giftConstruction july .established .ruledOut = .ruledOut := by decide +kernel
theorem check066 : giftConstruction july .established .unverified = .unverified := by decide +kernel
theorem check067 : priorNoticeExcludes (some (january.addDays (-1))) = .established := by decide +kernel
theorem check068 : priorNoticeExcludes (some january) = .ruledOut := by decide +kernel
theorem check069 : priorNoticeExcludes none = .unverified := by decide +kernel

end UKLaw.CheckedChurchAppointments2010
