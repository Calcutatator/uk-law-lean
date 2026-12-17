import Std

namespace UKLaw.PrimarySeries2010

private structure Counts where
  registrations : Nat
  addresses : Nat
  territory_rows : Nat
  whole_started : Nat
  started_by : Nat
  future : Nat
  outside_extent : Nat
  unresolved : Nat
  proof_files : Nat
  wholeStarted : Nat
  fullyStartedBy : Nat
  wholeStartScheduled : Nat
  remainderScheduled : Nat
  outsidePublishedExtent : Nat
  noWholeAuthorityLocated : Nat
  extentUnresolved : Nat
  conflictingWholeDates : Nat
  conflictingWholeAndRemainderDates : Nat

private def years : List Counts := [
  ⟨91, 71949, 287796, 121840, 13704, 0, 73060, 79192, 635, 121840, 13704, 0, 0, 73060, 77716, 1476, 0, 0⟩, -- 2010
  ⟨80, 58176, 232704, 79692, 29202, 0, 105091, 18719, 610, 79692, 29202, 0, 0, 105091, 16967, 1752, 0, 0⟩, -- 2011
  ⟨44, 36927, 147708, 46975, 28629, 0, 46676, 25428, 458, 46975, 28629, 0, 0, 46676, 20536, 4892, 0, 0⟩, -- 2012
  ⟨73, 44901, 179604, 27783, 15521, 0, 51103, 85197, 340, 27783, 15521, 0, 0, 51103, 78785, 6412, 0, 0⟩, -- 2013
  ⟨72, 55663, 222652, 13141, 1646, 0, 87710, 120155, 206, 13141, 1646, 0, 0, 87710, 108551, 11604, 0, 0⟩, -- 2014
  ⟨69, 39592, 158368, 19807, 91, 0, 53451, 85019, 213, 19807, 91, 0, 0, 53451, 75555, 9464, 0, 0⟩, -- 2015
  ⟨87, 60558, 242232, 23603, 7526, 0, 106121, 104982, 337, 23603, 7526, 0, 0, 106121, 97982, 7000, 0, 0⟩, -- 2016
  ⟨48, 33832, 135328, 15152, 2862, 0, 31688, 85626, 208, 15152, 2862, 0, 0, 31688, 78990, 6636, 0, 0⟩, -- 2017
  ⟨66, 32516, 130064, 17931, 177, 0, 29991, 81965, 214, 17931, 177, 0, 0, 29991, 73381, 8584, 0, 0⟩, -- 2018
  ⟨53, 17441, 69764, 9174, 519, 0, 27428, 32643, 87, 9174, 519, 0, 0, 27428, 30927, 1716, 0, 0⟩, -- 2019
  ⟨61, 44054, 176216, 30652, 655, 0, 59488, 85421, 194, 30652, 655, 0, 0, 59488, 60525, 24896, 0, 0⟩, -- 2020
  ⟨70, 34563, 138252, 29877, 1139, 0, 46137, 61099, 263, 29877, 1139, 0, 0, 46137, 58395, 2704, 0, 0⟩, -- 2021
  ⟨93, 40162, 160648, 29260, 7464, 54, 51696, 72174, 367, 29260, 7464, 0, 54, 51696, 70434, 1740, 0, 0⟩, -- 2022
  ⟨69, 53568, 214272, 55652, 7757, 0, 33654, 117209, 595, 55652, 7757, 0, 0, 33654, 111569, 5640, 0, 0⟩, -- 2023
  ⟨53, 27094, 108376, 10938, 3677, 1614, 37085, 55062, 180, 10938, 3677, 674, 940, 37085, 54618, 444, 0, 0⟩, -- 2024
  ⟨68, 36114, 144456, 17830, 11331, 3720, 60762, 50813, 333, 17830, 11331, 3201, 519, 60762, 49485, 1328, 0, 0⟩ -- 2025
]

private def partition (r : Counts) : Bool :=
  r.whole_started == r.wholeStarted &&
  r.started_by == r.fullyStartedBy &&
  r.future == r.wholeStartScheduled + r.remainderScheduled &&
  r.outside_extent == r.outsidePublishedExtent &&
  r.unresolved == r.noWholeAuthorityLocated + r.extentUnresolved + r.conflictingWholeDates + r.conflictingWholeAndRemainderDates &&
  r.territory_rows == 4 * r.addresses &&
  r.territory_rows == r.whole_started + r.started_by + r.future + r.outside_extent + r.unresolved

theorem annualPartitions : years.all partition = true := by decide +kernel

theorem summedReceipts :
    (years.map (·.registrations)).sum = 1097 ∧
    (years.map (·.addresses)).sum = 687110 ∧
    (years.map (·.territory_rows)).sum = 2748440 ∧
    (years.map (·.whole_started)).sum = 549307 ∧
    (years.map (·.started_by)).sum = 131900 ∧
    (years.map (·.future)).sum = 5388 ∧
    (years.map (·.outside_extent)).sum = 901141 ∧
    (years.map (·.unresolved)).sum = 1160704 ∧
    (years.map (·.proof_files)).sum = 5240 ∧
    2748440 = 4 * 687110 ∧
    2748440 = 549307 + 131900 + 5388 + 901141 + 1160704 := by decide +kernel

theorem extensionAndOpenRows :
    years.length = 16 ∧
    (years.take 1 |>.map (·.registrations)).sum = 83 + 8 ∧
    ((years.drop 1).map (·.registrations)).sum = 1006 ∧
    ((years.drop 1).map (·.addresses)).sum = 615161 ∧
    ((years.drop 1).map (·.territory_rows)).sum = 2460644 ∧
    (years.map (·.noWholeAuthorityLocated)).sum = 1064416 ∧
    (years.map (·.extentUnresolved)).sum = 96288 ∧
    (years.map (·.conflictingWholeDates)).sum = 0 ∧
    (years.map (·.conflictingWholeAndRemainderDates)).sum = 0 := by decide +kernel

end UKLaw.PrimarySeries2010
