import UKLaw.Legislation.ChurchAppointments2009

namespace UKLaw.CheckedChurchAppointments2009
open UKLaw.Legislation.ChurchAppointments2009

private def incumbent : Circumstances :=
  ⟨.provincesExceptIslands, .established, .other, .established, .ruledOut,
   .established, .neither, .ruledOut, .ruledOut⟩

-- key-b2a095fd71ddb26472b217a56be12d53
theorem check001 : appointment (.sectionNo 2) = .named ⟨2009, 7, 1, by decide +kernel⟩ ∧
    newDay (appointment (.sectionNo 2)) .ruledOut = some ⟨2009, 7, 1, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.sectionNo 2)) ⟨2009, 6, 11, by decide +kernel⟩ = false := by decide +kernel

-- key-4aad67cf0266d89a346e1b10cf7e5877
theorem check002 : appointment (.sectionNo 3) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.sectionNo 3)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.sectionNo 3)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-8e3145e271ca892a135219ec81b8d8e1
theorem check003 : appointment (.sectionNo 4) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.sectionNo 4)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.sectionNo 4)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-e61352fda03da688e65dc45262a1b963
theorem check004 : appointment (.sectionNo 5) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.sectionNo 5)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.sectionNo 5)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-591528b34af1928b722445126539b8f7
theorem check005 : appointment (.sectionNo 6) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.sectionNo 6)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.sectionNo 6)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-2b972a6ed1fe68de9db7dd1eb058b218
theorem check006 : appointment (.sectionNo 7) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.sectionNo 7)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.sectionNo 7)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-6dc67eb62f00ee4cb8bff87fda949aea
theorem check007 : appointment (.sectionNo 8) = .named ⟨2009, 11, 24, by decide +kernel⟩ ∧
    newDay (appointment (.sectionNo 8)) .ruledOut = some ⟨2009, 11, 24, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.sectionNo 8)) ⟨2009, 11, 24, by decide +kernel⟩ = true := by decide +kernel

-- key-642b0a5608d3827bb1f9a2eecbf3a3be
theorem check008 : appointment (.sectionNo 9) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.sectionNo 9)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.sectionNo 9)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-29788e4e87652aa357a654a3c92ed252
theorem check009 : appointment (.sectionNo 10) = .named ⟨2009, 7, 1, by decide +kernel⟩ ∧
    newDay (appointment (.sectionNo 10)) .ruledOut = some ⟨2009, 7, 1, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.sectionNo 10)) ⟨2009, 6, 11, by decide +kernel⟩ = false := by decide +kernel

-- key-b07e5736a6eea8bcded5a078a4ac83db
theorem check010 : appointment (.subsection11 1) = .named ⟨2010, 9, 27, by decide +kernel⟩ ∧
    newDay (appointment (.subsection11 1)) .ruledOut = some ⟨2010, 9, 27, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.subsection11 1)) ⟨2010, 9, 27, by decide +kernel⟩ = true := by decide +kernel

-- key-b07e5736a6eea8bcded5a078a4ac83db
theorem check011 : appointment (.subsection11 2) = .named ⟨2010, 9, 27, by decide +kernel⟩ ∧
    newDay (appointment (.subsection11 2)) .ruledOut = some ⟨2010, 9, 27, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.subsection11 2)) ⟨2010, 9, 27, by decide +kernel⟩ = true := by decide +kernel

-- key-b07e5736a6eea8bcded5a078a4ac83db
theorem check012 : appointment (.subsection11 3) = .named ⟨2010, 9, 27, by decide +kernel⟩ ∧
    newDay (appointment (.subsection11 3)) .ruledOut = some ⟨2010, 9, 27, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.subsection11 3)) ⟨2010, 9, 27, by decide +kernel⟩ = true := by decide +kernel

-- key-bbd5d01df5f8a73e8c7fca475bf59983
theorem check013 : appointment (.subsection11 4) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.subsection11 4)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.subsection11 4)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-bbd5d01df5f8a73e8c7fca475bf59983
theorem check014 : appointment (.subsection11 5) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.subsection11 5)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.subsection11 5)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-bbd5d01df5f8a73e8c7fca475bf59983
theorem check015 : appointment (.subsection11 6) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.subsection11 6)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.subsection11 6)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-bbd5d01df5f8a73e8c7fca475bf59983
theorem check016 : appointment (.subsection11 7) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.subsection11 7)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.subsection11 7)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-bbd5d01df5f8a73e8c7fca475bf59983
theorem check017 : appointment (.subsection11 8) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.subsection11 8)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.subsection11 8)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-97fed11b5d098839f6bbbac3aa178650
theorem check018 : appointment (.sectionNo 12) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.sectionNo 12)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.sectionNo 12)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-8907ef0276ed397f48738ea06ace6c05
theorem check019 : appointment (.sectionNo 13) = .named ⟨2009, 7, 1, by decide +kernel⟩ ∧
    newDay (appointment (.sectionNo 13)) .ruledOut = some ⟨2009, 7, 1, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.sectionNo 13)) ⟨2009, 6, 11, by decide +kernel⟩ = false := by decide +kernel

-- key-dd963915772e19257c10df3116beaec5
theorem check020 : appointment (.firstSchedule 1) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.firstSchedule 1)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.firstSchedule 1)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-717f2be068f6d79edc430353e250776c
theorem check021 : appointment (.firstSchedule 2) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.firstSchedule 2)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.firstSchedule 2)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-1faef843cf7337e0d1db68f0e528301c
theorem check022 : appointment (.secondSchedule 1) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 1)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 1)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-03796f28fd78b40f1aa49c9a8b46099b
theorem check023 : appointment (.secondSchedule 2) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 2)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 2)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-bb38acbbb3288927b63f76036c00dd1b
theorem check024 : appointment (.secondSchedule 3) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 3)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 3)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-ce3d5b2f29d25f4cc3e1ca842361c9c5
theorem check025 : appointment (.secondSchedule 4) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 4)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 4)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-5c31b1ae37a7dba2b1d4f8f0469316c4
theorem check026 : appointment (.secondSchedule 5) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 5)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 5)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-c22e3bc7a00f5da1ea78f12af96a00ff
theorem check027 : appointment (.secondSchedule 7) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 7)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 7)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-888397eea0be8d14d136beb6f5c0e685
theorem check028 : appointment (.secondSchedule 8) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 8)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 8)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-8c9d3d9c60a3aeae6c63f78988cc30a1
theorem check029 : appointment (.secondSchedule 9) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 9)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 9)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-5310affb0dc468696dc259bdbb161d7c
theorem check030 : appointment (.secondSchedule 11) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 11)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 11)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-5a7d9c81ab7b88681c78abe20be4b81d
theorem check031 : appointment (.secondSchedule 14) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 14)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 14)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-754e50f58d57ef48dd26a0edc4645f8a
theorem check032 : appointment (.secondSchedule 15) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 15)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 15)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-755866afffe21af9fc352ba46b708d2e
theorem check033 : appointment (.secondSchedule 16) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 16)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 16)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-f4ef01943c1ef58e5b4d1b293dc8872f
theorem check034 : appointment (.secondSchedule 17) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 17)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 17)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-b37703fa56ce40d88a17463c0aa04bd1
theorem check035 : appointment (.secondSchedule 18) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 18)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 18)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-018cd340b445a2d85486d5b4cba0e583
theorem check036 : appointment (.secondSchedule 19) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 19)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 19)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-e7cea811e718c2281af6b8292347daae
theorem check037 : appointment (.secondSchedule 20) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 20)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 20)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-8f1108660fe8d9b37be444a20b4ec718
theorem check038 : appointment (.secondSchedule 21) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 21)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 21)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-8b466f095f2705f825c550c706c115cd
theorem check039 : appointment (.secondSchedule 22) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.secondSchedule 22)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.secondSchedule 22)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-9e5927718d317f334976ea44079fb2b6
theorem check040 : appointment (.thirdSchedule) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.thirdSchedule)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.thirdSchedule)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- key-23419391e5a0fae6090689caf31d878a
theorem check041 : appointment (.sectionNo 1) = .remainderOnly ⟨2011, 1, 31, by decide +kernel⟩ ∧
    newDay (appointment (.sectionNo 1)) .ruledOut = some ⟨2011, 1, 31, by decide +kernel⟩ ∧
    agreesWithRecord (appointment (.sectionNo 1)) ⟨2011, 1, 31, by decide +kernel⟩ = true := by decide +kernel

-- Exception under 2010/8, later repeal is separate
theorem check042 : appointment (.secondSchedule 6) = .excepted ∧
    repealRecorded 6 (repealDay.addDays (-1)) = false ∧
    repealRecorded 6 repealDay = true := by decide +kernel

-- Exception under 2010/8, later repeal is separate
theorem check043 : appointment (.secondSchedule 10) = .excepted ∧
    repealRecorded 10 (repealDay.addDays (-1)) = false ∧
    repealRecorded 10 repealDay = true := by decide +kernel

-- Exception under 2010/8, later repeal is separate
theorem check044 : appointment (.secondSchedule 12) = .excepted ∧
    repealRecorded 12 (repealDay.addDays (-1)) = false ∧
    repealRecorded 12 repealDay = true := by decide +kernel

-- Exception under 2010/8, later repeal is separate
theorem check045 : appointment (.secondSchedule 13) = .excepted ∧
    repealRecorded 13 (repealDay.addDays (-1)) = false ∧
    repealRecorded 13 repealDay = true := by decide +kernel

-- Instrument dated before the appointed day
theorem check046 : firstDated = ⟨2009, 6, 11, by decide +kernel⟩ ∧
    firstDated.addDays 20 = firstDay := by decide +kernel

-- Recorded repeal date
theorem check047 : repealDay = ⟨2012, 7, 1, by decide +kernel⟩ := by decide +kernel

-- S.11(3) two hypothetical five-year calculations
theorem check048 : lastLayingDay .powerAndLimit = ⟨2015, 9, 26, by decide +kernel⟩ ∧
    lastLayingDay .remainingSubsections = ⟨2016, 1, 30, by decide +kernel⟩ := by decide +kernel

-- S.11(3) witness of sensitivity to the start assumption
theorem check049 : outsideLayingPeriod ⟨2015, 10, 1, by decide +kernel⟩ .powerAndLimit = true ∧
    outsideLayingPeriod ⟨2015, 10, 1, by decide +kernel⟩ .remainingSubsections = false := by decide +kernel

-- Remainder caution
theorem check050 : newDay (appointment (.sectionNo 1)) .unverified = none ∧
    newDay (appointment (.sectionNo 1)) .established = none ∧
    byDay (appointment (.sectionNo 1)) = some remaining := by decide +kernel

-- Schedule limits
theorem check051 : repealRecorded 1 repealDay = false ∧ repealRecorded 19 repealDay = false ∧
    appointment (.secondSchedule 23) = .invalid ∧ appointment (.sectionNo 14) = .invalid := by decide +kernel

-- Opening and written declaration
theorem check052 : tenureGate (remaining.addDays (-1)) incumbent = .ruledOut ∧
    tenureGate remaining incumbent = .established ∧
    tenureGate remaining { incumbent with received := .ruledOut } = .ruledOut ∧
    tenureGate remaining { incumbent with received := .unverified } = .unverified := by decide +kernel

-- Existing specified holder
theorem check053 : tenureGate remaining { incumbent with role := .specified, received := .ruledOut } = .established := by decide +kernel

-- Excluded office
theorem check054 : tenureGate remaining { incumbent with clearOfSection9Exclusions := .ruledOut } = .ruledOut := by decide +kernel

-- Local controls
theorem check055 : tenureGate remaining { incumbent with place := .isleOfMan } = .unverified ∧
    tenureGate remaining { incumbent with place := .channelIslands } = .unverified ∧
    tenureGate remaining { incumbent with place := .outside } = .ruledOut := by decide +kernel

-- Pending proceedings
theorem check056 : tenureGate remaining { incumbent with enquiry := .incumbentAtReceipt } = .ruledOut ∧
    tenureGate remaining { incumbent with enquiry := .incumbentAtReceipt, concluded := .established } = .ruledOut ∧
    tenureGate (remaining.addDays 10) { incumbent with enquiry := .incumbentAtReceipt, concluded := .established, notice := .established } = .established := by decide +kernel

-- Team ministry
theorem check057 : tenureGate remaining { incumbent with role := .specified, enquiry := .teamVicarAtOpening, concluded := .established, notice := .unverified } = .unverified := by decide +kernel

-- Freehold timing
theorem check058 : lossOfFreehold .established none = some remaining ∧
    lossOfFreehold .ruledOut (some (remaining.addDays 1)) = some (remaining.addDays 1) ∧
    lossOfFreehold .unverified none = none := by decide +kernel

end UKLaw.CheckedChurchAppointments2009
